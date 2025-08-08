cmake_minimum_required(VERSION 3.10...3.31)

if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.10)
    cmake_policy(SET CMP0074 NEW)
    set(CMAKE_DEPRECATION_WARNING OFF)
endif()

project("native-lib")

set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/../src/main/jniLibs/${ANDROID_ABI})

add_library(native-lib SHARED native-lib.cpp)

find_library(log-lib log)

target_link_libraries(native-lib ${log-lib})