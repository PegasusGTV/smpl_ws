#----------------------------------------------------------------
# Generated CMake target import file for configuration "Release".
#----------------------------------------------------------------

# Commands may need to know the format version.
set(CMAKE_IMPORT_FILE_VERSION 1)

# Import target "smpl::smpl-shared" for configuration "Release"
set_property(TARGET smpl::smpl-shared APPEND PROPERTY IMPORTED_CONFIGURATIONS RELEASE)
set_target_properties(smpl::smpl-shared PROPERTIES
  IMPORTED_LOCATION_RELEASE "/home/ros/project/catkin_ws/devel/lib/libsmpl.so.0.0.0"
  IMPORTED_SONAME_RELEASE "libsmpl.so.0.0"
  )

list(APPEND _IMPORT_CHECK_TARGETS smpl::smpl-shared )
list(APPEND _IMPORT_CHECK_FILES_FOR_smpl::smpl-shared "/home/ros/project/catkin_ws/devel/lib/libsmpl.so.0.0.0" )

# Commands beyond this point should not need to know the version.
set(CMAKE_IMPORT_FILE_VERSION)
