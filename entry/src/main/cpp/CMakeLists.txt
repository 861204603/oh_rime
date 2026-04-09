# the minimum version of CMake.
cmake_minimum_required(VERSION 3.5.0)
project(MyApplication6)

set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})
set(LIBS_SO_PATH ${CMAKE_CURRENT_SOURCE_DIR}/../../../libs/${OHOS_ARCH})
set(LIBS_A_PATH ${CMAKE_CURRENT_SOURCE_DIR}/libs/${OHOS_ARCH})

include_directories(
    ${NATIVERENDER_ROOT_PATH}/include
)

add_library(entry SHARED napi_init.cpp)

target_link_libraries(entry PUBLIC

    ${LIBS_SO_PATH}/librime.so.1
    ${LIBS_SO_PATH}/libglog.so.1
    ${LIBS_SO_PATH}/libmarisa.so.0
    ${LIBS_SO_PATH}/libopencc.so.1.1

    ${LIBS_A_PATH}/libboost_regex.a
    ${LIBS_A_PATH}/libleveldb.a
    ${LIBS_A_PATH}/libyaml-cpp.a

    libace_napi.z.so
    libhilog_ndk.z.so
)
set(CMAKE_VERBOSE_MAKEFILE ON)