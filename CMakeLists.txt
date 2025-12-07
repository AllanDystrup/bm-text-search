cmake_minimum_required(VERSION 4.0)

project(bm C)

set(CMAKE_C_STANDARD 11)

set(SOURCE_FILES bm.c bool.c error.c bool.h error.h general.h
        bm.c)

add_executable(bm ${SOURCE_FILES})
