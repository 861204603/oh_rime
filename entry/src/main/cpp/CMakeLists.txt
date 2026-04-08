
cmake_minimum_required(VERSION 3.5.0)
project(RiYiIME)

# 使用 cpp 17
#set(CMAKE_CXX_STANDARD 17)
#set(CMAKE_CXX_STANDARD_REQUIRED ON)
#set(CMAKE_CXX_EXTENSIONS OFF)

set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})
set(LIBS_S_PATH ${CMAKE_CURRENT_SOURCE_DIR}/soLibs/${OHOS_ARCH})
set(LIBS_A_PATH ${CMAKE_CURRENT_SOURCE_DIR}/../../../libs/${OHOS_ARCH})

if(DEFINED PACKAGE_FIND_FILE)
    include(${PACKAGE_FIND_FILE})
endif()

include_directories(${NATIVERENDER_ROOT_PATH}
                    ${NATIVERENDER_ROOT_PATH}/include)

add_library(entry SHARED napi_init.cpp)
target_link_libraries(entry PUBLIC libace_napi.z.so
${LIBS_S_PATH}/librime.so.1
${LIBS_S_PATH}/libglog.so.1
${LIBS_S_PATH}/libmarisa.so.0
${LIBS_S_PATH}/libopencc.so.1.1
${LIBS_A_PATH}/libboost_regex.a
${LIBS_A_PATH}/libleveldb.a
${LIBS_A_PATH}/libyaml-cpp.a
)

target_link_libraries(entry PUBLIC libhilog_ndk.z.so)
