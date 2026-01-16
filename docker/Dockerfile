# ROS1 Noetic + MoveIt + Gazebo11 on Ubuntu 20.04
# Updated to match scene_builder.zip dependencies
FROM ubuntu:20.04

ARG DEBIAN_FRONTEND=noninteractive
ARG USERNAME=ros
ARG UID=1000
ARG GID=1000

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    ROS_DISTRO=noetic \
    QT_X11_NO_MITSHM=1

SHELL ["/bin/bash", "-c"]

# --- Base OS + build tools + X11/GL for RViz/Gazebo ---
RUN apt-get update && apt-get install -y \
    tzdata locales sudo ca-certificates gnupg2 lsb-release \
    build-essential cmake git curl wget unzip nano vim less \
    libgl1-mesa-dev libglu1-mesa mesa-utils freeglut3-dev \
    libx11-xcb1 libxinerama1 libxcursor1 libxi6 x11-apps \
    python3 python3-pip python3-setuptools python3-dev \
    python3-numpy python3-scipy \
    && rm -rf /var/lib/apt/lists/*

# Locale/timezone
RUN ln -snf /usr/share/zoneinfo/Etc/UTC /etc/localtime && echo Etc/UTC > /etc/timezone \
 && locale-gen en_US.UTF-8 && update-locale LANG=en_US.UTF-8

# --- ROS repo & key ---
RUN echo "deb http://packages.ros.org/ros/ubuntu $(lsb_release -sc) main" \
      > /etc/apt/sources.list.d/ros1-latest.list \
 && curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | apt-key add -

# --- ROS Noetic + MoveIt + Gazebo + tooling ---
# desktop-full includes rviz, ros_comm, many drivers; we still add:
# moveit, gazebo integration, ros_control, controllers, TF, xacro, OMPL, nav stack, utils
# Added geometric_shapes (required by scene_builder) and other MoveIt dependencies
RUN apt-get update && apt-get install -y \
    ros-noetic-desktop-full \
    python3-rosdep python3-rosinstall python3-rosinstall-generator python3-vcstool \
    ros-noetic-catkin python3-catkin-tools \
    ros-noetic-moveit ros-noetic-moveit-visual-tools ros-noetic-moveit-resources-panda-moveit-config \
    ros-noetic-moveit-core ros-noetic-moveit-ros-planning ros-noetic-moveit-ros-planning-interface \
    ros-noetic-moveit-commander ros-noetic-moveit-ros-move-group \
    ros-noetic-geometric-shapes \
    ros-noetic-shape-msgs ros-noetic-visualization-msgs \
    gazebo11 ros-noetic-gazebo-ros ros-noetic-gazebo-plugins ros-noetic-gazebo-ros-control \
    ros-noetic-ros-control ros-noetic-ros-controllers ros-noetic-controller-manager \
    ros-noetic-joint-state-controller ros-noetic-joint-state-publisher-gui ros-noetic-robot-state-publisher \
    ros-noetic-tf2-ros ros-noetic-tf ros-noetic-xacro ros-noetic-ompl \
    ros-noetic-navigation ros-noetic-costmap-2d ros-noetic-amcl ros-noetic-map-server \
    ros-noetic-diff-drive-controller ros-noetic-transmission-interface ros-noetic-urdf ros-noetic-kdl-parser \
    ros-noetic-message-generation ros-noetic-message-runtime \
    ros-noetic-std-msgs ros-noetic-geometry-msgs ros-noetic-sensor-msgs \
    ros-noetic-rospy ros-noetic-roscpp \
    && rm -rf /var/lib/apt/lists/*

# rosdep init/update
RUN rosdep init || true && rosdep update

# Python tools for scripts (including geometric_shapes Python bindings if needed)
RUN pip3 install --no-cache-dir \
    numpy scipy \
    pyquaternion \
    trimesh \
    && rm -rf /root/.cache/pip

# --- Create non-root dev user ---
RUN groupadd -g ${GID} ${USERNAME} && \
    useradd -m -u ${UID} -g ${GID} -s /bin/bash ${USERNAME} && \
    usermod -aG sudo ${USERNAME} && \
    echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME}

USER ${USERNAME}
ENV HOME=/home/${USERNAME}
WORKDIR ${HOME}

# --- Catkin workspace skeleton ---
RUN mkdir -p ${HOME}/catkin_ws/src && \
    echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> ${HOME}/.bashrc && \
    echo "source ${HOME}/catkin_ws/devel/setup.bash || true" >> ${HOME}/.bashrc && \
    echo "export QT_X11_NO_MITSHM=1" >> ${HOME}/.bashrc


# Entry script to source ROS and overlay
USER root
COPY ros_entrypoint.sh /ros_entrypoint.sh
RUN chmod +x /ros_entrypoint.sh
USER ${USERNAME}

ENTRYPOINT ["/ros_entrypoint.sh"]
CMD ["bash"]
