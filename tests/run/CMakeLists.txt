# Run tests: each NAME.m is compiled by the stock clang, linked with the
# runtime into a static aarch64 ELF program, run, and its output compared
# with NAME.out.
#
# The GNUstep 2.0 ABI exists for ELF only, so the programs are ELF programs
# whatever the host is. zig supplies the linker, and for a Linux program
# the C library (musl). How a program runs depends on the host:
#
# - an aarch64 Linux host runs it directly;
# - an arm64 Mac links it with host/guest.c instead of musl and runs it
#   inside a macOS process, through objex-host (host/loader.c); with
#   OBJEX_RUN_VM it runs a Linux program in a qemu VM instead;
# - any other host runs a Linux program in a qemu VM.
#
# OBJEX_RUN, when set, is the command that runs a program instead.

find_program(ZIG NAMES zig)
if(NOT ZIG)
    message(STATUS "zig not found: the run tests are skipped")
    return()
endif()

set(RUN_TARGET aarch64-linux-musl)
set(RUN_DIR ${CMAKE_CURRENT_BINARY_DIR})

option(OBJEX_RUN_VM "On an arm64 Mac: run the programs in a qemu VM, not in objex-host" OFF)
if(CMAKE_HOST_SYSTEM_NAME STREQUAL "Linux" AND CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL "aarch64")
    set(run_mode direct)
elseif(TARGET objex-host AND NOT OBJEX_RUN_VM)
    set(run_mode host)
else()
    set(run_mode vm)
endif()

set(run_depends)
set(link_depends)
if(run_mode STREQUAL "direct")
    set(run_default "")
elseif(run_mode STREQUAL "host")
    set(run_default $<TARGET_FILE:objex-host>)
    set(run_depends objex-host)
else()
    find_program(QEMU NAMES qemu-system-aarch64)
    if(NOT QEMU)
        message(STATUS "qemu-system-aarch64 not found: the run tests are skipped")
        return()
    endif()
    # The kernel of the virtual machine: Alpine's, as released.
    set(kernel ${RUN_DIR}/vmlinuz-virt)
    file(DOWNLOAD
        https://dl-cdn.alpinelinux.org/alpine/v3.25/releases/aarch64/netboot-3.25.1/vmlinuz-virt
        ${kernel}
        EXPECTED_HASH SHA256=76c75d9e2f489ff3616ab70108891d4a5966e5dd96065a4bd17f0738c213e85a)
    add_custom_command(OUTPUT ${RUN_DIR}/init
        COMMAND ${ZIG} cc -target ${RUN_TARGET} -static -Os -s
                ${CMAKE_CURRENT_SOURCE_DIR}/vm/init.c -o ${RUN_DIR}/init
        DEPENDS vm/init.c)
    set(run_default ${CMAKE_CURRENT_SOURCE_DIR}/vm/run.sh ${kernel} ${RUN_DIR}/init
        ${CMAKE_CURRENT_SOURCE_DIR}/vm/mkcpio.py)
    set(run_depends ${RUN_DIR}/init)
endif()
set(OBJEX_RUN "" CACHE STRING "Command that runs a program (empty: the default for the host)")
# A build directory from before objex-host holds the VM's command here.
if(OBJEX_RUN MATCHES "/vm/run.sh" AND NOT run_mode STREQUAL "vm")
    message(STATUS "OBJEX_RUN named the VM, which this build does not use: cleared")
    set(OBJEX_RUN "" CACHE STRING "Command that runs a program (empty: the default for the host)" FORCE)
endif()
if(OBJEX_RUN)
    set(run_command ${OBJEX_RUN})
else()
    set(run_command ${run_default})
endif()
message(STATUS "Run tests: ${run_mode}")

# Darwin reserves x18 (the platform register), and its kernel may clear
# it, so no code of a program may use it. The flag is the same for a
# Linux program, so that both kinds are built from the same objects. zig
# overrides -ffixed-x18 with its own CPU features, so it is told this way.
set(zig_x18 -mcpu=baseline+reserve_x18)
set(clang_x18 -ffixed-x18)

# The runtime, compiled for the target. Exceptions pass through its
# frames, so it has unwind tables.
set(RUNTIME_DIR ${CMAKE_SOURCE_DIR}/runtime)
set(runtime_sources util.c heap.c class.c load.c arc.c weak.c property.c block.c
    exception.c misc.c api.c state.c value.c
    method.c answer.c moment.c world.c dispatch.c msgsend_aarch64.S)
set(runtime_objects)
foreach(src ${runtime_sources})
    set(obj ${RUN_DIR}/runtime_${src}.o)
    add_custom_command(OUTPUT ${obj}
        COMMAND ${ZIG} cc -target ${RUN_TARGET} -O2 -g -funwind-tables ${zig_x18} -Wall
                -Werror -Wno-unused-parameter -c ${RUNTIME_DIR}/${src} -o ${obj}
        DEPENDS ${RUNTIME_DIR}/${src} ${RUNTIME_DIR}/abi.h ${RUNTIME_DIR}/runtime.h
                ${RUNTIME_DIR}/kept.h)
    list(APPEND runtime_objects ${obj})
endforeach()

# The stock Objective-C compiler, for the library and the tests alike.
set(objc ${OBJC_CLANG} -x objective-c -target aarch64-unknown-linux-gnu
    -fobjc-runtime=gnustep-2.0 -fobjc-exceptions -fblocks -nostdinc
    ${clang_x18} -I${CMAKE_SOURCE_DIR}/lib -Wall -Werror)

# The library. It counts references itself: no ARC.
set(LIB_DIR ${CMAKE_SOURCE_DIR}/lib)
set(lib_sources Object.m Number.m String.m Array.m Dictionary.m World.m)
foreach(src ${lib_sources})
    set(obj ${RUN_DIR}/lib_${src}.o)
    add_custom_command(OUTPUT ${obj}
        COMMAND ${objc} -O2 -g -c ${LIB_DIR}/${src} -o ${obj}
        DEPENDS ${LIB_DIR}/${src} ${LIB_DIR}/objex.h ${LIB_DIR}/private.h)
    list(APPEND runtime_objects ${obj})
endforeach()

# The part of the runtime that is written in Objective-C.
add_custom_command(OUTPUT ${RUN_DIR}/runtime_frame.m.o
    COMMAND ${objc} -O2 -g -c ${RUNTIME_DIR}/frame.m -o ${RUN_DIR}/runtime_frame.m.o
    DEPENDS ${RUNTIME_DIR}/frame.m)
list(APPEND runtime_objects ${RUN_DIR}/runtime_frame.m.o)

# The runtime and the library as one archive, which a program links whole:
# classes are found by name too, so nothing of it may be left out.
set(OBJEX_LIB ${CMAKE_BINARY_DIR}/libobjex.a)
add_custom_command(OUTPUT ${OBJEX_LIB}
    COMMAND ${CMAKE_COMMAND} -E rm -f ${OBJEX_LIB}
    COMMAND ${ZIG} ar rcs ${OBJEX_LIB} ${runtime_objects}
    DEPENDS ${runtime_objects})
if(run_mode STREQUAL "host")
    # A program for objex-host: guest.c is its C library, the host's
    # unwinder unwinds it, and it is linked at a fixed address, so that
    # loading it needs no relocation.
    set(guest ${RUN_DIR}/guest.o)
    add_custom_command(OUTPUT ${guest}
        COMMAND ${ZIG} cc -target ${RUN_TARGET} -O2 -g -funwind-tables ${zig_x18}
                -fno-builtin -Wall -Werror -c ${CMAKE_SOURCE_DIR}/host/guest.c -o ${guest}
        DEPENDS ${CMAKE_SOURCE_DIR}/host/guest.c ${CMAKE_SOURCE_DIR}/host/table.h)
    set(link ${ZIG} cc -target ${RUN_TARGET} -static -nostdlib
        -Wl,--image-base=0x200000000000 -Wl,-e,objex_guest_start -Wl,--eh-frame-hdr)
    set(link_objex -Wl,--whole-archive ${OBJEX_LIB} -Wl,--no-whole-archive ${guest})
    set(link_depends ${guest})
else()
    set(link ${ZIG} cc -target ${RUN_TARGET} -static)
    set(link_objex -Wl,--whole-archive ${OBJEX_LIB} -Wl,--no-whole-archive -lunwind)
endif()

# run_test(NAME [SOURCE file] [FLAGS flag...] [FAILS]): compiles the source
# (NAME.m by default) with ARC and the flags, and expects NAME.out. With
# FAILS the program must end with a failure.
set(programs)
function(run_test name)
    cmake_parse_arguments(T "FAILS" "SOURCE" "FLAGS" ${ARGN})
    if(NOT T_SOURCE)
        set(T_SOURCE ${name}.m)
    endif()
    set(obj ${RUN_DIR}/${name}.o)
    set(exe ${RUN_DIR}/${name})
    add_custom_command(OUTPUT ${obj}
        COMMAND ${objc} -fobjc-arc ${T_FLAGS}
                -c ${CMAKE_CURRENT_SOURCE_DIR}/${T_SOURCE} -o ${obj}
        DEPENDS ${T_SOURCE} test.h ${LIB_DIR}/objex.h)
    add_custom_command(OUTPUT ${exe}
        COMMAND ${link} ${obj} ${link_objex} -o ${exe}
        DEPENDS ${obj} ${OBJEX_LIB} ${link_depends})
    set(programs ${programs} ${exe} PARENT_SCOPE)
    set(fails)
    if(T_FAILS)
        set(fails -f)
    endif()
    add_test(NAME Run.${name}
        COMMAND ${CMAKE_CURRENT_SOURCE_DIR}/check.sh ${fails}
                ${CMAKE_CURRENT_SOURCE_DIR}/${name}.out
                ${run_command} ${exe})
    set_tests_properties(Run.${name} PROPERTIES TIMEOUT 60)
endfunction()

run_test(dispatch)
run_test(objects)
run_test(lifetime)
run_test(lifetime_O2 SOURCE lifetime.m FLAGS -O2)
run_test(blocks)
run_test(blocks_O2 SOURCE blocks.m FLAGS -O2)
run_test(exceptions FLAGS -fobjc-arc-exceptions)
run_test(literals)
run_test(kept)
run_test(kept_O2 SOURCE kept.m FLAGS -O2)
run_test(keepers)
run_test(rules FLAGS -fobjc-arc-exceptions)
run_test(worlds FLAGS -fobjc-arc-exceptions)
run_test(worlds_O2 SOURCE worlds.m FLAGS -fobjc-arc-exceptions -O2)
run_test(lazy FLAGS -fobjc-arc-exceptions)
run_test(values FLAGS -fobjc-arc-exceptions)
run_test(values_O2 SOURCE values.m FLAGS -fobjc-arc-exceptions -O2)
run_test(fault_no_method SOURCE faults.m FLAGS -DCASE=1 FAILS)
run_test(fault_uncaught SOURCE faults.m FLAGS -DCASE=2 FAILS)
run_test(fault_dead SOURCE faults.m FLAGS -DCASE=3 FAILS)
run_test(fault_copy SOURCE faults.m FLAGS -DCASE=4 -Wno-unused-value FAILS)
run_test(fault_world SOURCE faults.m FLAGS -DCASE=5 FAILS)

# Benchmarks: built with the tests, run with `make bench`. Their output is
# times, so they are not tests.
set(bench_exe ${RUN_DIR}/bench_send)
add_custom_command(OUTPUT ${RUN_DIR}/bench_send.o
    COMMAND ${objc} -fobjc-arc -O2 -Wno-unused-value
            -c ${CMAKE_SOURCE_DIR}/tests/bench/send.m -o ${RUN_DIR}/bench_send.o
    DEPENDS ${CMAKE_SOURCE_DIR}/tests/bench/send.m ${LIB_DIR}/objex.h)
add_custom_command(OUTPUT ${bench_exe}
    COMMAND ${link} ${RUN_DIR}/bench_send.o ${link_objex} -o ${bench_exe}
    DEPENDS ${RUN_DIR}/bench_send.o ${OBJEX_LIB} ${link_depends})
add_custom_target(bench COMMAND ${run_command} ${bench_exe} DEPENDS ${bench_exe} ${run_depends}
    USES_TERMINAL)

add_custom_target(run_programs ALL DEPENDS ${programs} ${run_depends})

# The programs in examples/, built but not run.
include(${CMAKE_SOURCE_DIR}/examples/build.cmake)
