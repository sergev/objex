# Run tests: each NAME.m is compiled by the stock clang, linked with the
# runtime into a static aarch64 Linux program, run, and its output compared
# with NAME.out.
#
# The GNUstep 2.0 ABI exists for ELF only, so the programs are Linux
# programs whatever the host is. zig supplies the C library (musl) and the
# linker; OBJEX_RUN is the command that runs such a program.

find_program(ZIG NAMES zig)
if(NOT ZIG)
    message(STATUS "zig not found: the run tests are skipped")
    return()
endif()

set(RUN_TARGET aarch64-linux-musl)
set(RUN_DIR ${CMAKE_CURRENT_BINARY_DIR})

# How to run a static aarch64 Linux program. Empty: run it directly (an
# aarch64 Linux host). Default elsewhere: a qemu virtual machine.
if(CMAKE_HOST_SYSTEM_NAME STREQUAL "Linux" AND CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL "aarch64")
    set(run_default "")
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
set(OBJEX_RUN "${run_default}" CACHE STRING "Command that runs a static aarch64 Linux program")

# The runtime, compiled for the target.
set(RUNTIME_DIR ${CMAKE_SOURCE_DIR}/runtime)
set(runtime_sources load.c msgsend_aarch64.S)
set(runtime_objects)
foreach(src ${runtime_sources})
    set(obj ${RUN_DIR}/runtime_${src}.o)
    add_custom_command(OUTPUT ${obj}
        COMMAND ${ZIG} cc -target ${RUN_TARGET} -O2 -g -Wall -Werror -c
                ${RUNTIME_DIR}/${src} -o ${obj}
        DEPENDS ${RUNTIME_DIR}/${src} ${RUNTIME_DIR}/abi.h)
    list(APPEND runtime_objects ${obj})
endforeach()

set(run_tests dispatch)
set(programs)
foreach(name ${run_tests})
    set(obj ${RUN_DIR}/${name}.o)
    set(exe ${RUN_DIR}/${name})
    # The same compiler and ABI as the cases of the boundary.
    add_custom_command(OUTPUT ${obj}
        COMMAND ${OBJC_CLANG} -x objective-c -target aarch64-unknown-linux-gnu
                -fobjc-runtime=gnustep-2.0 -fobjc-exceptions -fblocks -nostdinc
                -I${CMAKE_CURRENT_SOURCE_DIR} -Wall -Werror
                -c ${CMAKE_CURRENT_SOURCE_DIR}/${name}.m -o ${obj}
        DEPENDS ${name}.m)
    add_custom_command(OUTPUT ${exe}
        COMMAND ${ZIG} cc -target ${RUN_TARGET} -static ${obj} ${runtime_objects} -o ${exe}
        DEPENDS ${obj} ${runtime_objects})
    list(APPEND programs ${exe})
    add_test(NAME Run.${name}
        COMMAND ${CMAKE_CURRENT_SOURCE_DIR}/check.sh ${CMAKE_CURRENT_SOURCE_DIR}/${name}.out
                ${OBJEX_RUN} ${exe})
    set_tests_properties(Run.${name} PROPERTIES TIMEOUT 60)
endforeach()

add_custom_target(run_programs ALL DEPENDS ${programs} ${run_depends})
