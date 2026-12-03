project (aoc LANGUAGES CXX)
add_executable(aoc ./aoc.cpp)
set (CMAKE_CXX_FLAGS  "-O3 -Wall -std=c++17")
set (CMAKE_EXPORT_COMPILE_COMMANDS ON)
