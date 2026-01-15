# generated from catkin/cmake/template/pkgConfig.cmake.in

# append elements to a list and remove existing duplicates from the list
# copied from catkin/cmake/list_append_deduplicate.cmake to keep pkgConfig
# self contained
macro(_list_append_deduplicate listname)
  if(NOT "${ARGN}" STREQUAL "")
    if(${listname})
      list(REMOVE_ITEM ${listname} ${ARGN})
    endif()
    list(APPEND ${listname} ${ARGN})
  endif()
endmacro()

# append elements to a list if they are not already in the list
# copied from catkin/cmake/list_append_unique.cmake to keep pkgConfig
# self contained
macro(_list_append_unique listname)
  foreach(_item ${ARGN})
    list(FIND ${listname} ${_item} _index)
    if(_index EQUAL -1)
      list(APPEND ${listname} ${_item})
    endif()
  endforeach()
endmacro()

# pack a list of libraries with optional build configuration keywords
# copied from catkin/cmake/catkin_libraries.cmake to keep pkgConfig
# self contained
macro(_pack_libraries_with_build_configuration VAR)
  set(${VAR} "")
  set(_argn ${ARGN})
  list(LENGTH _argn _count)
  set(_index 0)
  while(${_index} LESS ${_count})
    list(GET _argn ${_index} lib)
    if("${lib}" MATCHES "^(debug|optimized|general)$")
      math(EXPR _index "${_index} + 1")
      if(${_index} EQUAL ${_count})
        message(FATAL_ERROR "_pack_libraries_with_build_configuration() the list of libraries '${ARGN}' ends with '${lib}' which is a build configuration keyword and must be followed by a library")
      endif()
      list(GET _argn ${_index} library)
      list(APPEND ${VAR} "${lib}${CATKIN_BUILD_CONFIGURATION_KEYWORD_SEPARATOR}${library}")
    else()
      list(APPEND ${VAR} "${lib}")
    endif()
    math(EXPR _index "${_index} + 1")
  endwhile()
endmacro()

# unpack a list of libraries with optional build configuration keyword prefixes
# copied from catkin/cmake/catkin_libraries.cmake to keep pkgConfig
# self contained
macro(_unpack_libraries_with_build_configuration VAR)
  set(${VAR} "")
  foreach(lib ${ARGN})
    string(REGEX REPLACE "^(debug|optimized|general)${CATKIN_BUILD_CONFIGURATION_KEYWORD_SEPARATOR}(.+)$" "\\1;\\2" lib "${lib}")
    list(APPEND ${VAR} "${lib}")
  endforeach()
endmacro()


if(sbpl_collision_checking_CONFIG_INCLUDED)
  return()
endif()
set(sbpl_collision_checking_CONFIG_INCLUDED TRUE)

# set variables for source/devel/install prefixes
if("TRUE" STREQUAL "TRUE")
  set(sbpl_collision_checking_SOURCE_PREFIX /home/ros/project/catkin_ws/src/smpl/sbpl_collision_checking)
  set(sbpl_collision_checking_DEVEL_PREFIX /home/ros/project/catkin_ws/devel/.private/sbpl_collision_checking)
  set(sbpl_collision_checking_INSTALL_PREFIX "")
  set(sbpl_collision_checking_PREFIX ${sbpl_collision_checking_DEVEL_PREFIX})
else()
  set(sbpl_collision_checking_SOURCE_PREFIX "")
  set(sbpl_collision_checking_DEVEL_PREFIX "")
  set(sbpl_collision_checking_INSTALL_PREFIX /home/ros/project/catkin_ws/install)
  set(sbpl_collision_checking_PREFIX ${sbpl_collision_checking_INSTALL_PREFIX})
endif()

# warn when using a deprecated package
if(NOT "" STREQUAL "")
  set(_msg "WARNING: package 'sbpl_collision_checking' is deprecated")
  # append custom deprecation text if available
  if(NOT "" STREQUAL "TRUE")
    set(_msg "${_msg} ()")
  endif()
  message("${_msg}")
endif()

# flag project as catkin-based to distinguish if a find_package()-ed project is a catkin project
set(sbpl_collision_checking_FOUND_CATKIN_PROJECT TRUE)

if(NOT "/home/ros/project/catkin_ws/src/smpl/sbpl_collision_checking/include;/usr/include/eigen3;/usr/include;/opt/ros/noetic/include;/home/ros/project/catkin_ws/devel/lib/cmake/smpl/../../../include " STREQUAL " ")
  set(sbpl_collision_checking_INCLUDE_DIRS "")
  set(_include_dirs "/home/ros/project/catkin_ws/src/smpl/sbpl_collision_checking/include;/usr/include/eigen3;/usr/include;/opt/ros/noetic/include;/home/ros/project/catkin_ws/devel/lib/cmake/smpl/../../../include")
  if(NOT " " STREQUAL " ")
    set(_report "Check the issue tracker '' and consider creating a ticket if the problem has not been reported yet.")
  elseif(NOT " " STREQUAL " ")
    set(_report "Check the website '' for information and consider reporting the problem.")
  else()
    set(_report "Report the problem to the maintainer 'Andrew Dornbush <andrew.dornbush@gmail.com>' and request to fix the problem.")
  endif()
  foreach(idir ${_include_dirs})
    if(IS_ABSOLUTE ${idir} AND IS_DIRECTORY ${idir})
      set(include ${idir})
    elseif("${idir} " STREQUAL "include ")
      get_filename_component(include "${sbpl_collision_checking_DIR}/../../../include" ABSOLUTE)
      if(NOT IS_DIRECTORY ${include})
        message(FATAL_ERROR "Project 'sbpl_collision_checking' specifies '${idir}' as an include dir, which is not found.  It does not exist in '${include}'.  ${_report}")
      endif()
    else()
      message(FATAL_ERROR "Project 'sbpl_collision_checking' specifies '${idir}' as an include dir, which is not found.  It does neither exist as an absolute directory nor in '/home/ros/project/catkin_ws/src/smpl/sbpl_collision_checking/${idir}'.  ${_report}")
    endif()
    _list_append_unique(sbpl_collision_checking_INCLUDE_DIRS ${include})
  endforeach()
endif()

set(libraries "sbpl_collision_checking;/opt/ros/noetic/lib/liboctomap.so;/opt/ros/noetic/lib/liboctomath.so;/home/ros/project/catkin_ws/devel/lib/libsmpl.so.0.0.0")
foreach(library ${libraries})
  # keep build configuration keywords, generator expressions, target names, and absolute libraries as-is
  if("${library}" MATCHES "^(debug|optimized|general)$")
    list(APPEND sbpl_collision_checking_LIBRARIES ${library})
  elseif(${library} MATCHES "^-l")
    list(APPEND sbpl_collision_checking_LIBRARIES ${library})
  elseif(${library} MATCHES "^-")
    # This is a linker flag/option (like -pthread)
    # There's no standard variable for these, so create an interface library to hold it
    if(NOT sbpl_collision_checking_NUM_DUMMY_TARGETS)
      set(sbpl_collision_checking_NUM_DUMMY_TARGETS 0)
    endif()
    # Make sure the target name is unique
    set(interface_target_name "catkin::sbpl_collision_checking::wrapped-linker-option${sbpl_collision_checking_NUM_DUMMY_TARGETS}")
    while(TARGET "${interface_target_name}")
      math(EXPR sbpl_collision_checking_NUM_DUMMY_TARGETS "${sbpl_collision_checking_NUM_DUMMY_TARGETS}+1")
      set(interface_target_name "catkin::sbpl_collision_checking::wrapped-linker-option${sbpl_collision_checking_NUM_DUMMY_TARGETS}")
    endwhile()
    add_library("${interface_target_name}" INTERFACE IMPORTED)
    if("${CMAKE_VERSION}" VERSION_LESS "3.13.0")
      set_property(
        TARGET
        "${interface_target_name}"
        APPEND PROPERTY
        INTERFACE_LINK_LIBRARIES "${library}")
    else()
      target_link_options("${interface_target_name}" INTERFACE "${library}")
    endif()
    list(APPEND sbpl_collision_checking_LIBRARIES "${interface_target_name}")
  elseif(${library} MATCHES "^\\$<")
    list(APPEND sbpl_collision_checking_LIBRARIES ${library})
  elseif(TARGET ${library})
    list(APPEND sbpl_collision_checking_LIBRARIES ${library})
  elseif(IS_ABSOLUTE ${library})
    list(APPEND sbpl_collision_checking_LIBRARIES ${library})
  else()
    set(lib_path "")
    set(lib "${library}-NOTFOUND")
    # since the path where the library is found is returned we have to iterate over the paths manually
    foreach(path /home/ros/project/catkin_ws/devel/.private/sbpl_collision_checking/lib;/home/ros/project/catkin_ws/devel/lib;/opt/ros/noetic/lib)
      find_library(lib ${library}
        PATHS ${path}
        NO_DEFAULT_PATH NO_CMAKE_FIND_ROOT_PATH)
      if(lib)
        set(lib_path ${path})
        break()
      endif()
    endforeach()
    if(lib)
      _list_append_unique(sbpl_collision_checking_LIBRARY_DIRS ${lib_path})
      list(APPEND sbpl_collision_checking_LIBRARIES ${lib})
    else()
      # as a fall back for non-catkin libraries try to search globally
      find_library(lib ${library})
      if(NOT lib)
        message(FATAL_ERROR "Project '${PROJECT_NAME}' tried to find library '${library}'.  The library is neither a target nor built/installed properly.  Did you compile project 'sbpl_collision_checking'?  Did you find_package() it before the subdirectory containing its code is included?")
      endif()
      list(APPEND sbpl_collision_checking_LIBRARIES ${lib})
    endif()
  endif()
endforeach()

set(sbpl_collision_checking_EXPORTED_TARGETS "")
# create dummy targets for exported code generation targets to make life of users easier
foreach(t ${sbpl_collision_checking_EXPORTED_TARGETS})
  if(NOT TARGET ${t})
    add_custom_target(${t})
  endif()
endforeach()

set(depends "eigen_conversions;geometric_shapes;geometry_msgs;leatherman;moveit_core;moveit_msgs;octomap_msgs;roscpp;smpl_ros;sensor_msgs;shape_msgs;urdf;visualization_msgs")
foreach(depend ${depends})
  string(REPLACE " " ";" depend_list ${depend})
  # the package name of the dependency must be kept in a unique variable so that it is not overwritten in recursive calls
  list(GET depend_list 0 sbpl_collision_checking_dep)
  list(LENGTH depend_list count)
  if(${count} EQUAL 1)
    # simple dependencies must only be find_package()-ed once
    if(NOT ${sbpl_collision_checking_dep}_FOUND)
      find_package(${sbpl_collision_checking_dep} REQUIRED NO_MODULE)
    endif()
  else()
    # dependencies with components must be find_package()-ed again
    list(REMOVE_AT depend_list 0)
    find_package(${sbpl_collision_checking_dep} REQUIRED NO_MODULE ${depend_list})
  endif()
  _list_append_unique(sbpl_collision_checking_INCLUDE_DIRS ${${sbpl_collision_checking_dep}_INCLUDE_DIRS})

  # merge build configuration keywords with library names to correctly deduplicate
  _pack_libraries_with_build_configuration(sbpl_collision_checking_LIBRARIES ${sbpl_collision_checking_LIBRARIES})
  _pack_libraries_with_build_configuration(_libraries ${${sbpl_collision_checking_dep}_LIBRARIES})
  _list_append_deduplicate(sbpl_collision_checking_LIBRARIES ${_libraries})
  # undo build configuration keyword merging after deduplication
  _unpack_libraries_with_build_configuration(sbpl_collision_checking_LIBRARIES ${sbpl_collision_checking_LIBRARIES})

  _list_append_unique(sbpl_collision_checking_LIBRARY_DIRS ${${sbpl_collision_checking_dep}_LIBRARY_DIRS})
  _list_append_deduplicate(sbpl_collision_checking_EXPORTED_TARGETS ${${sbpl_collision_checking_dep}_EXPORTED_TARGETS})
endforeach()

set(pkg_cfg_extras "")
foreach(extra ${pkg_cfg_extras})
  if(NOT IS_ABSOLUTE ${extra})
    set(extra ${sbpl_collision_checking_DIR}/${extra})
  endif()
  include(${extra})
endforeach()
