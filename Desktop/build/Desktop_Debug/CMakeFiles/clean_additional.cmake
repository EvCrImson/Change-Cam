# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appDesktop_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appDesktop_autogen.dir/ParseCache.txt"
  "appDesktop_autogen"
  )
endif()
