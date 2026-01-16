cmake_minimum_required(VERSION 3.0.2)
project(task_egraph)

## 1. FIND STANDARD ROS PACKAGES
## We add everything your code uses: KDL, Eigen, TF, Visualizations
find_package(catkin REQUIRED COMPONENTS
  roscpp
  moveit_msgs
  geometry_msgs
  shape_msgs
  visualization_msgs
  std_msgs
  eigen_conversions
  kdl_conversions
  tf_conversions
  moveit_core
  moveit_ros_planning_interface
)

## 2. FIND SYSTEM LIBRARIES
find_package(Eigen3 REQUIRED)

## 3. DEFINE INCLUDES
## We mix standard ROS includes with your local research code paths
include_directories(
  include
  ${catkin_INCLUDE_DIRS}
  ${EIGEN3_INCLUDE_DIRS}
  
  /home/ros/project/catkin_ws/devel/include
  # --- LOCAL RESEARCH PACKAGES (Brute Force) ---
  
  # 1. Leatherman (Utils & Print)
  ${CMAKE_CURRENT_SOURCE_DIR}/../leatherman/include
  
  # 2. SMPL Core (Distance Map, Graphs)
  ${CMAKE_CURRENT_SOURCE_DIR}/../smpl/smpl/include
  
  # 3. SMPL ROS (Planner Interface, Visualizer)
  ${CMAKE_CURRENT_SOURCE_DIR}/../smpl/smpl_ros/include
  
  # 4. Collision Checking (Collision Space)
  ${CMAKE_CURRENT_SOURCE_DIR}/../smpl/sbpl_collision_checking/include
  
  # 5. KDL Robot Model (Kinematics)
  ${CMAKE_CURRENT_SOURCE_DIR}/../smpl/sbpl_kdl_robot_model/include

  # 6. URDF Robot Model (Model Parsing)
  ${CMAKE_CURRENT_SOURCE_DIR}/../smpl/smpl_urdf_robot_model/include
)

catkin_package()

## 4. BUILD EXECUTABLE
add_executable(research_node 
  src/research_node.cpp
  src/collision_space_scene.cpp 
)

## 5. LINK LIBRARIES
## We link standard ROS libs + your local compiled SMPL library
target_link_libraries(research_node
  ${catkin_LIBRARIES}
  # Link against the compiled SMPL library file
  /home/ros/project/catkin_ws/devel/lib/libsmpl.so
  # If Leatherman linker errors appear, uncomment this:
  # /home/ros/project/catkin_ws/devel/lib/libleatherman.so
  /home/ros/project/catkin_ws/devel/lib/libleatherman.so
  /home/ros/project/catkin_ws/devel/lib/libsbpl_collision_checking.so
  /home/ros/project/catkin_ws/devel/lib/libsbpl_kdl_robot_model.so
  /home/ros/project/catkin_ws/devel/lib/libscene_builder.so
  /home/ros/project/catkin_ws/devel/lib/libsmpl_ros.so
  /home/ros/project/catkin_ws/devel/lib/libsmpl_urdf_robot_model.so
)