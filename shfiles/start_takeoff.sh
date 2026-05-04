#!/usr/bin/env bash
set -e

# Ground robot "start": clear E-stop and keep the vehicle stopped until RViz sends a goal.
WS_DIR="${VEHICLE_WS:-/home/pc/vehicle_ws}"
source "${WS_DIR}/devel/setup.bash"

rostopic pub -1 /emergency_stop std_msgs/UInt8 "data: 0"
rostopic pub -1 /vel_cmd geometry_msgs/Twist \
  "{linear: {x: 0.0, y: 0.0, z: 0.0}, angular: {x: 0.0, y: 0.0, z: 0.0}}"
