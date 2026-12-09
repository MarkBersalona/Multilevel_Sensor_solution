# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/../bootloader-storage-internal-single-zwave-ota/cmake_gcc")
  file(MAKE_DIRECTORY "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/../bootloader-storage-internal-single-zwave-ota/cmake_gcc")
endif()
file(MAKE_DIRECTORY
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/../bootloader-storage-internal-single-zwave-ota/cmake_gcc/build"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/bootloader-storage-internal-single-zwave-ota-prefix"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/bootloader-storage-internal-single-zwave-ota-prefix/tmp"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/bootloader-storage-internal-single-zwave-ota-prefix/src/bootloader-storage-internal-single-zwave-ota-stamp"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/bootloader-storage-internal-single-zwave-ota-prefix/src"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/bootloader-storage-internal-single-zwave-ota-prefix/src/bootloader-storage-internal-single-zwave-ota-stamp"
)

set(configSubDirs base)
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/bootloader-storage-internal-single-zwave-ota-prefix/src/bootloader-storage-internal-single-zwave-ota-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/bootloader-storage-internal-single-zwave-ota-prefix/src/bootloader-storage-internal-single-zwave-ota-stamp${cfgdir}") # cfgdir has leading slash
endif()
