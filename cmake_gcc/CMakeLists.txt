# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(zwave_soc_multilevel_sensor_ota)

include(ExternalProject)

ExternalProject_Add(zwave_soc_multilevel_sensor
  SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/../zwave_soc_multilevel_sensor/cmake_gcc
  BINARY_DIR ${CMAKE_CURRENT_LIST_DIR}/../zwave_soc_multilevel_sensor/cmake_gcc/build
  CMAKE_ARGS --preset project
  BUILD_COMMAND ${CMAKE_COMMAND} --build . --config $<CONFIG>
  INSTALL_COMMAND ""
  BUILD_ALWAYS true
  USES_TERMINAL_BUILD 1
  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/../zwave_soc_multilevel_sensor/cmake_gcc
)
ExternalProject_Add(bootloader-storage-internal-single-zwave-ota
  SOURCE_DIR ${CMAKE_CURRENT_LIST_DIR}/../bootloader-storage-internal-single-zwave-ota/cmake_gcc
  BINARY_DIR ${CMAKE_CURRENT_LIST_DIR}/../bootloader-storage-internal-single-zwave-ota/cmake_gcc/build
  CMAKE_ARGS --preset project
  BUILD_COMMAND ${CMAKE_COMMAND} --build . --config $<CONFIG>
  INSTALL_COMMAND ""
  BUILD_ALWAYS true
  USES_TERMINAL_BUILD 1
  WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/../bootloader-storage-internal-single-zwave-ota/cmake_gcc
)

ExternalProject_Add_StepDependencies(bootloader-storage-internal-single-zwave-ota build zwave_soc_multilevel_sensor)


set(post_build_command ${POST_BUILD_EXE} postbuild "./zwave_soc_multilevel_sensor_ota.slpb")


add_custom_target(postbuild ALL
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)

add_dependencies(postbuild zwave_soc_multilevel_sensor bootloader-storage-internal-single-zwave-ota)

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJylU21r2zAQ/ivGlNF+iJVusA+etzKaDQx2M+YUNhAYRb6m2mSdp5PjsrH/vmsSNymsgdKPOt3zcrpHf+IqL78U+WW++F5Xi+tZPq+reXG9yOdXdTmffSriNM4u7lobrcGTQfdexufJVMYROI2NcSsufKwu81zGFx+kly4rK7R94FaKGOcovSPDTbchdKkQwzAkw5sE/Uq8nk7PxbeyqPQttGpiHAXlNDA3I1KHV6oF6pSGbUOBWoWtgwMuMlYtKdHYCiIxSieg0TPTxlEUZbSr785cGTtLbHoLX+EGPE8EFJmGBcjqZED/cyOfNCooGYsD8KycwY1x5p7hacQDgCEdUlj2xjZVgO7ggq/25ZNTnqNVrgF/Fj0gole/egzvTk7HKc7E70GtoSbUddvbYCyswdYEjtDXGFRCtltuUZn4n2omnvKTdR5/gA6R49fnuY4o8aLsfiefUykrU/Ay3tY7DpKy3IOqrb1xCCmPUosjnpaIwaLiV5pQQK9WwOEJ4J2yE+JIWphsuCd4v4WXmXye1kFGxKOQjEEUj5KYif1n2RTiv/8AblNHNA===END_SIMPLICITY_STUDIO_METADATA