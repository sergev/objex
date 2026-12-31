# The examples: built like the run tests, but not run. Included from
# tests/run/CMakeLists.txt, which defines objc, link and link_objex.
# Run one by hand, e.g. build/host/objex-host build/examples/spreadsheet.

set(EXAMPLES_SRC ${CMAKE_SOURCE_DIR}/examples)
set(EXAMPLES_DIR ${CMAKE_BINARY_DIR}/examples)
file(MAKE_DIRECTORY ${EXAMPLES_DIR})
set(example_programs)
foreach(name spreadsheet typecheck budget)
    set(obj ${EXAMPLES_DIR}/${name}.o)
    set(exe ${EXAMPLES_DIR}/${name})
    add_custom_command(OUTPUT ${obj}
        COMMAND ${objc} -fobjc-arc -fobjc-arc-exceptions -c ${EXAMPLES_SRC}/${name}.m -o ${obj}
        DEPENDS ${EXAMPLES_SRC}/${name}.m ${LIB_DIR}/objex.h)
    add_custom_command(OUTPUT ${exe}
        COMMAND ${link} ${obj} ${link_objex} -o ${exe}
        DEPENDS ${obj} ${OBJEX_LIB} ${link_depends})
    list(APPEND example_programs ${exe})
endforeach()
add_custom_target(examples ALL DEPENDS ${example_programs} ${run_depends})
# The archive and guest.o are outputs of run_programs too. Two targets
# that build the same output race in a parallel build, so the examples
# wait for the tests' programs.
add_dependencies(examples run_programs)
