--- launch_all_simulations.sh (原始)


+++ launch_all_simulations.sh (修改后)
#!/bin/bash
# 组合启动所有仿真组件的脚本

# 检查ROS2是否已安装
if ! command -v ros2 &> /dev/null; then
    echo "⚠️  ROS2未检测到，请先安装ROS2 Humble Hawksbill"
    exit 1
fi

# 设置环境变量
export LIDAR_TYPE=A1
export MACHINE_TYPE=JetRover_Mecanum
export HOST=jetbot
export MASTER=jetbot
export use_sim_time=true

# 源码安装环境
source /workspace/install/setup.bash

# 启动各个仿真组件 (后台运行)
echo "启动机器人模型显示..."
gnome-terminal --title="Robot Display" -- bash -c "source /opt/ros/humble/setup.bash; source /workspace/install/setup.bash; ros2 launch jetrover_description display.launch.py; exec bash" &

sleep 3

echo "启动SLAM建图仿真..."
gnome-terminal --title="SLAM Simulation" -- bash -c "source /opt/ros/humble/setup.bash; source /workspace/install/setup.bash; ros2 launch jetrover_slam slam.launch.py sim:=true; exec bash" &

sleep 3

echo "启动导航仿真..."
gnome-terminal --title="Navigation Simulation" -- bash -c "source /opt/ros/humble/setup.bash; source /workspace/install/setup.bash; ros2 launch jetrover_navigation navigation.launch.py sim:=true; exec bash" &

sleep 3

echo "启动控制器..."
gnome-terminal --title="Controller" -- bash -c "source /opt/ros/humble/setup.bash; source /workspace/install/setup.bash; ros2 launch jetrover_control teleop_keyboard.launch.py; exec bash" &

sleep 3

echo "启动Gazebo仿真环境..."
gnome-terminal --title="Gazebo Simulation" -- bash -c "source /opt/ros/humble/setup.bash; source /workspace/install/setup.bash; ros2 launch jetrover_gazebo world.launch.py; exec bash" &

sleep 3

echo "启动视觉系统..."
gnome-terminal --title="Vision System" -- bash -c "source /opt/ros/humble/setup.bash; source /workspace/install/setup.bash; ros2 launch jetrover_vision vision.launch.py sim:=true; exec bash" &

echo "✅ 所有仿真组件已启动在独立窗口中"
echo "📱 您可以在RViz中查看机器人状态，并通过话题控制机器人"