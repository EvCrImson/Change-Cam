# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appChange_Cam_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appChange_Cam_autogen.dir/ParseCache.txt"
  "appChange_Cam_autogen"
  )
endif()
