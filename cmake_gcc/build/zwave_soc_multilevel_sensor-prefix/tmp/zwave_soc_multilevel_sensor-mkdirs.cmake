# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/../zwave_soc_multilevel_sensor/cmake_gcc")
  file(MAKE_DIRECTORY "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/../zwave_soc_multilevel_sensor/cmake_gcc")
endif()
file(MAKE_DIRECTORY
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/../zwave_soc_multilevel_sensor/cmake_gcc/build"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/zwave_soc_multilevel_sensor-prefix"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/zwave_soc_multilevel_sensor-prefix/tmp"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/zwave_soc_multilevel_sensor-prefix/src/zwave_soc_multilevel_sensor-stamp"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/zwave_soc_multilevel_sensor-prefix/src"
  "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/zwave_soc_multilevel_sensor-prefix/src/zwave_soc_multilevel_sensor-stamp"
)

set(configSubDirs base)
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/zwave_soc_multilevel_sensor-prefix/src/zwave_soc_multilevel_sensor-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "F:/SiLabs6_projects/Multilevel_Sensor_solution/cmake_gcc/build/zwave_soc_multilevel_sensor-prefix/src/zwave_soc_multilevel_sensor-stamp${cfgdir}") # cfgdir has leading slash
endif()
