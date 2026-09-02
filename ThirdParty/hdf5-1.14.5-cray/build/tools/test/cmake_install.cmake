# Install script for directory: /users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/tools/test

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/users/mariotcl/Validation-Tcheby/ThirdParty/lib/intel/hdf5")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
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
  set(CMAKE_INSTALL_SO_NO_EXE "0")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/opt/cray/pe/cce/20.0.0/binutils/x86_64/x86_64-pc-linux-gnu/bin/objdump")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5diff/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5ls/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/misc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5import/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5repack/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5jam/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5copy/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5stat/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5dump/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/h5format_convert/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/tools/test/perform/cmake_install.cmake")
endif()

