# the minimum version of CMake.
cmake_minimum_required(VERSION 3.5.0)
project(MyApplication6)

set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})

if(DEFINED PACKAGE_FIND_FILE)
    include(${PACKAGE_FIND_FILE})
endif()

include_directories(${NATIVERENDER_ROOT_PATH}
                    ${NATIVERENDER_ROOT_PATH}/include)

add_library(entry SHARED napi_init.cpp)
target_link_libraries(entry PUBLIC libace_napi.z.so)

set(BOOST_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/boost/${OHOS_ARCH}")
set(GLOG_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/glog/${OHOS_ARCH}")
set(YAML_CPP_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/yaml-cpp/${OHOS_ARCH}")
set(LEVELDB_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/leveldb/${OHOS_ARCH}")
set(MARISA_TRIE_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/marisa-trie/${OHOS_ARCH}")
set(OPENCC_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/OpenCC/${OHOS_ARCH}")
set(RIME_ROOT "${CMAKE_CURRENT_SOURCE_DIR}/thirdparty/rime/${OHOS_ARCH}")

include_directories(
    ${BOOST_ROOT}/include
    ${GLOG_ROOT}/include
    ${YAML_CPP_ROOT}/include
    ${LEVELDB_ROOT}/include
    ${MARISA_TRIE_ROOT}/include
    ${OPENCC_ROOT}/include
    ${RIME_ROOT}/include
)

# 链接库路径
link_directories(
    ${BOOST_ROOT}/lib
    ${GLOG_ROOT}/lib
    ${YAML_CPP_ROOT}/lib
    ${LEVELDB_ROOT}/lib
    ${MARISA_TRIE_ROOT}/lib
    ${OPENCC_ROOT}/lib
    ${RIME_ROOT}/lib
)

target_link_libraries(entry PUBLIC
    ${BOOST_ROOT}/lib/libboost_regex.a
    ${GLOG_ROOT}/lib/libglog.so.1
    ${YAML_CPP_ROOT}/lib/libyaml-cpp.a
    ${LEVELDB_ROOT}/lib/libleveldb.a
    ${MARISA_TRIE_ROOT}/lib/libmarisa.so.0
    ${OPENCC_ROOT}/lib/libopencc.so.1.1
    ${RIME_ROOT}/lib/librime.so.1
)

target_link_libraries(entry PUBLIC libhilog_ndk.z.so)