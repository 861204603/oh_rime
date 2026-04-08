# the minimum version of CMake.
cmake_minimum_required(VERSION 3.5.0)
project(MyApplication6)

set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})
set(LIB_A_PATH ${CMAKE_CURRENT_SOURCE_DIR}/../../../libs/${OHOS_ARCH})
set(LIB_SO_PATH ${CMAKE_CURRENT_SOURCE_DIR}/libs/${OHOS_ARCH})

include_directories(
    ${NATIVERENDER_ROOT_PATH}
    ${NATIVERENDER_ROOT_PATH}/include
)

add_library(entry SHARED napi_init.cpp)

target_link_libraries(entry PUBLIC
    libace_napi.z.so
    libhilog_ndk.z.so
    ${LIB_A_PATH}/libboost_regex.a
    ${LIB_SO_PATH}/libglog.so.1
    ${LIB_A_PATH}/libyaml-cpp.a
    ${LIB_A_PATH}/libleveldb.a
    ${LIB_SO_PATH}/libmarisa.so.0
    ${LIB_SO_PATH}/libopencc.so.1.1
    ${LIB_SO_PATH}/librime.so.1
)

target_link_libraries(entry PUBLIC   libhilog_ndk.z.so  )

if(DEFINED PACKAGE_FIND_FILE)
    include(${PACKAGE_FIND_FILE})
endif()