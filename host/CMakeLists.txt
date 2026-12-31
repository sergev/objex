# objex-host: runs an objex program (an ELF linked with guest.c) inside a
# macOS process. Built by the native compiler.
add_executable(objex-host loader.c)
target_compile_options(objex-host PRIVATE -Wall -Werror)
set_target_properties(objex-host PROPERTIES RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR})
