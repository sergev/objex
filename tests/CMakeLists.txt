include(FetchContent)
FetchContent_Declare(
    googletest
    URL https://github.com/google/googletest/archive/refs/tags/v1.17.0.tar.gz
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
)
set(INSTALL_GTEST OFF CACHE BOOL "" FORCE)
set(BUILD_GMOCK OFF CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

# The compiler under study: a stock clang, never patched.
find_program(OBJC_CLANG NAMES clang REQUIRED)
find_program(OBJC_NM NAMES llvm-nm nm REQUIRED)
set(OBJC_TARGET "aarch64-unknown-linux-gnu" CACHE STRING "Target triple of the cases")

add_executable(objc_abi_tests harness.cpp abi_test.cpp)
target_link_libraries(objc_abi_tests PRIVATE GTest::gtest_main)
target_compile_definitions(objc_abi_tests PRIVATE
    OBJC_CLANG="${OBJC_CLANG}"
    OBJC_TARGET="${OBJC_TARGET}"
    OBJC_NM="${OBJC_NM}"
    CASES_DIR="${CMAKE_CURRENT_SOURCE_DIR}/cases"
    GOLDEN_DIR="${CMAKE_CURRENT_SOURCE_DIR}/golden"
    PRIMITIVES_FILE="${CMAKE_CURRENT_SOURCE_DIR}/primitives.txt"
    OUT_DIR="${CMAKE_CURRENT_BINARY_DIR}/out")

include(GoogleTest)
gtest_discover_tests(objc_abi_tests)

add_subdirectory(run)
