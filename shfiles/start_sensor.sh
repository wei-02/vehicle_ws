# Serial permissions are handled by shfiles/install_serial_udev_rules.sh
roslaunch mavros px4.launch fcu_url:=/dev/px4:921600 & sleep 3;
rosrun mavros mavcmd long 511 105 5000 0 0 0 0 0 & sleep 1;
rosrun mavros mavcmd long 511 31 5000 0 0 0 0 0 & sleep 1;

# source /home/pc/real_drone_400/devel/setup.bash;
# roslaunch realsense2_camera rs_camera.launch & sleep 3;

# cd mid360lio_ws;
# cd /home/pc/ws_livox;
source /home/pc/ws_livox/devel/setup.bash;
roslaunch livox_ros_driver2 msg_MID360.launch
