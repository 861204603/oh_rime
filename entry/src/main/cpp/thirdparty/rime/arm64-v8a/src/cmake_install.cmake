# Install script for directory: /home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/src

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
   "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/lib/librime.so.1.13.0;/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/lib/librime.so.1")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/lib" TYPE SHARED_LIBRARY FILES
    "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/lib/librime.so.1.13.0"
    "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/lib/librime.so.1"
    )
  foreach(file
      "$ENV{DESTDIR}/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/lib/librime.so.1.13.0"
      "$ENV{DESTDIR}/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/lib/librime.so.1"
      )
    if(EXISTS "${file}" AND
       NOT IS_SYMLINK "${file}")
      if(CMAKE_INSTALL_DO_STRIP)
        execute_process(COMMAND "/home/feiyu/linux/native/llvm/bin/llvm-strip" "${file}")
      endif()
    endif()
  endforeach()
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/lib/librime.so")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/feiyu/tpc_c_cplusplus/lycium/usr/rime/arm64-v8a/lib" TYPE SHARED_LIBRARY FILES "/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/lib/librime.so")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  include("/home/feiyu/tpc_c_cplusplus/thirdparty/rime/librime-1.13.0/arm64-v8a-build/src/CMakeFiles/rime.dir/install-cxx-module-bmi-Release.cmake" OPTIONAL)
endif()

