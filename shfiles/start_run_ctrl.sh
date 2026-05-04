#!/usr/bin/env bash
WS_DIR="${VEHICLE_WS:-/home/pc/vehicle_ws}"
GROUND_CTRL_PORT="${GROUND_CTRL_PORT:-/dev/dji_a_board}"
GROUND_CTRL_BAUD="${GROUND_CTRL_BAUD:-115200}"
GROUND_CTRL_PROTOCOL="${GROUND_CTRL_PROTOCOL:-dji_a_board}"
GROUND_CTRL_PARITY="${GROUND_CTRL_PARITY:-even}"
GROUND_CTRL_MAX_W="${GROUND_CTRL_MAX_W:-1.5}"
GROUND_CTRL_MIN_W="${GROUND_CTRL_MIN_W:-0.7}"

source "${WS_DIR}/devel/setup.bash"

roslaunch ground_ctrl run_ctrl.launch \
  port:="${GROUND_CTRL_PORT}" \
  baud_rate:="${GROUND_CTRL_BAUD}" \
  protocol:="${GROUND_CTRL_PROTOCOL}" \
  parity:="${GROUND_CTRL_PARITY}" \
  rc_enabled:=false \
  rc_link_required:=false \
  max_angular_z:="${GROUND_CTRL_MAX_W}" \
  min_angular_z:="${GROUND_CTRL_MIN_W}"
