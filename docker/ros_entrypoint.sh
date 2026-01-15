#!/usr/bin/env bash
set -e

# Source ROS + overlay if it exists
source "/opt/ros/${ROS_DISTRO}/setup.bash"

# Source the project workspace if it exists (mounted at /home/ros/project)
if [ -f "$HOME/project/catkin_ws/devel/setup.bash" ]; then
  source "$HOME/project/catkin_ws/devel/setup.bash"
fi

# Also try the default workspace location (for backwards compatibility)
if [ -f "$HOME/catkin_ws/devel/setup.bash" ]; then
  source "$HOME/catkin_ws/devel/setup.bash"
fi

# Change to project directory if it exists (for convenience)
if [ -d "$HOME/project" ]; then
  cd "$HOME/project" || true
fi

# GUI stability inside container
export QT_X11_NO_MITSHM=1

exec "$@"
