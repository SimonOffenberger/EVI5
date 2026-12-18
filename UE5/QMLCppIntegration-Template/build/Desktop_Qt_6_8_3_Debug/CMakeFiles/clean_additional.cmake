# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appQMLCppIntegration_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appQMLCppIntegration_autogen.dir/ParseCache.txt"
  "appQMLCppIntegration_autogen"
  )
endif()
