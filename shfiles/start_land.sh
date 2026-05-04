#!/usr/bin/env bash

# Ground robot "land": enter E-stop and send an immediate zero velocity command.
WS_DIR="${VEHICLE_WS:-/home/pc/vehicle_ws}"
source "${WS_DIR}/devel/setup.bash"

rostopic pub -1 /emergency_stop std_msgs/UInt8 "data: 1"
rostopic pub -1 /vel_cmd geometry_msgs/Twist \
  "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}"
