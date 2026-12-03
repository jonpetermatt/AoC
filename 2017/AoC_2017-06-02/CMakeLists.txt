project (Debug
	LANGUAGES CXX)
add_executable (debug debug.cpp)
set(CMAKE_CXX_FLAGS  "-Wall -std=c++17")
set( CMAKE_EXPORT_COMPILE_COMMANDS ON )

