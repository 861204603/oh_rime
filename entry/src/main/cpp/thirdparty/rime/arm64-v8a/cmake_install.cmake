# Install script for directory: /home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "Release")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "TRUE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/home/feiyu/linux/native/llvm/bin/llvm-objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/share/cmake/rime/RimeConfig.cmake")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/share/cmake/rime" TYPE FILE FILES "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/cmake/RimeConfig.cmake")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/include/rime_api.h;/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/include/rime_api_deprecated.h;/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/include/rime_api_stdbool.h;/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/include/rime_levers_api.h")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/include" TYPE FILE FILES
    "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/src/rime_api.h"
    "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/src/rime_api_deprecated.h"
    "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/src/rime_api_stdbool.h"
    "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/src/rime_levers_api.h"
    )
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for each subdirectory.
  include("/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/plugins/cmake_install.cmake")
  include("/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/src/cmake_install.cmake")
  include("/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/tools/cmake_install.cmake")
  include("/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/test/cmake_install.cmake")

endif()

if(CMAKE_INSTALL_COMPONENT)
  set(CMAKE_INSTALL_MANIFEST "install_manifest_${CMAKE_INSTALL_COMPONENT}.txt")
else()
  set(CMAKE_INSTALL_MANIFEST "install_manifest.txt")
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
file(WRITE "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/${CMAKE_INSTALL_MANIFEST}"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
