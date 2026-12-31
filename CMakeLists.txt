cmake_minimum_required(VERSION 3.20)
project(objex LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

enable_testing()
# On an arm64 Mac, objex programs can run in this process's place.
if(CMAKE_HOST_SYSTEM_NAME STREQUAL "Darwin" AND CMAKE_HOST_SYSTEM_PROCESSOR STREQUAL "arm64")
    add_subdirectory(host)
endif()
add_subdirectory(tests)
