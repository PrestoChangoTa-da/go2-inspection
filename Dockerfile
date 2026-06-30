FROM ros:kilted

# Install necessary utilities and Python tools
RUN apt-get update && apt-get install -y \
    git \
    python3-pip \
    python3-colcon-common-extensions \
    ros-kilted-ros-gz \
    ros-kilted-nav2-bringup \
    ros-kilted-nav2-map-server \
    ros-kilted-nav2-lifecycle-manager \
    ros-kilted-nav2-controller \
    ros-kilted-nav2-planner \
    ros-kilted-nav2-smoother \
    ros-kilted-nav2-behaviors \
    ros-kilted-nav2-bt-navigator \
    ros-kilted-rtabmap-slam \
    ros-kilted-rtabmap-sync \
    ros-kilted-slam-toolbox \
    ros-kilted-octomap-server \
    ros-kilted-gz-ros2-control \
    ros-kilted-controller-manager \
    ros-kilted-joint-state-broadcaster \
    ros-kilted-joint-trajectory-controller \
    ros-kilted-twist-mux \
    ros-kilted-explore-lite \
    ros-kilted-pointcloud-to-laserscan \
    ros-kilted-robot-state-publisher \
    ros-kilted-joint-state-publisher \
    ros-kilted-xacro \
    ros-kilted-rviz2 \
    && rm -rf /var/lib/apt/lists/*

# Install python dependencies for mission control / MCP
RUN pip3 install --no-cache-dir \
    fastmcp \
    numpy \
    opencv-python \
    --break-system-packages

# Set up the workspace directory
ENV ROS_WS=/workspace
WORKDIR $ROS_WS

# Copy the source code into the container (used to resolve dependencies)
COPY . ./src/go2-inspection

# Update rosdep and install any remaining dependencies automatically based on package.xml files
RUN apt-get update && rosdep update && \
    rosdep install -y --from-paths src --ignore-src --rosdistro kilted && \
    rm -rf /var/lib/apt/lists/*

# Build the workspace
RUN bash -c "source /opt/ros/kilted/setup.bash && colcon build"

# Copy the entrypoint script
COPY docker_entrypoint.sh /
RUN chmod +x /docker_entrypoint.sh

ENTRYPOINT ["/docker_entrypoint.sh"]
CMD ["bash"]
