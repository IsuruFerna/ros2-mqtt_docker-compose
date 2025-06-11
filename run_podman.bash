#!/bin/bash

# Allow local container root access to X server
xhost +SI:localuser:root

# Set XAUTH file path
XAUTH=/tmp/.podman.xauth
touch $XAUTH

# Ensure correct permissions
chmod 600 $XAUTH

# Run Podman container
podman run -it \
  --name=ros2_smautocaby \
  --env ROS_DOMAIN_ID=50 \
  --env ROS_LOCALHOST_ONLY=1 \
  --env DISPLAY=$DISPLAY \
  --env QT_X11_NO_MITSHM=1 \
  --env XAUTHORITY=$XAUTH \
  --volume /tmp/.X11-unix:/tmp/.X11-unix:rw \
  --volume $XAUTH:$XAUTH:rw \
  --volume /root/ros2_ws:/ros2_ws:rw \
  --net=host \
  --privileged \
  osrf/ros:humble-desktop \
  bash -c "source /opt/ros/humble/setup.bash && cd /ros2_ws && exec bash"

echo "Container exited."
