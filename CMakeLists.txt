cmake_minimum_required(VERSION 3.10)

project(opengl LANGUAGES CXX)

set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} "${CMAKE_SOURCE_DIR}/CMake/Modules/")

find_package(GLFW3 3.3 REQUIRED)

set(EXT_SOURCE_DIR "${CMAKE_SOURCE_DIR}/external/src")

add_executable(${PROJECT_NAME} "${EXT_SOURCE_DIR}/glad.c" "${CMAKE_SOURCE_DIR}/src/main.cpp")

target_include_directories(${PROJECT_NAME} PUBLIC "${EXT_INCLUDE_DIR}/glad" "${EXT_INCLUDE_DIR}/KHR" ${GLFW3_INCLUDE_DIR})

target_link_libraries(${PROJECT_NAME} ${CMAKE_DL_LIBS} ${GLFW3_LIBRARY})
