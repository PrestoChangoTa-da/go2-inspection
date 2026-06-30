#!/bin/bash
set -e

# Source the base ROS installation
source "/opt/ros/kilted/setup.bash"

# Source the built workspace if it exists
if [ -f "/workspace/install/setup.bash" ]; then
    source "/workspace/install/setup.bash"
fi

# Execute the user command
exec "$@"
