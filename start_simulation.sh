--- start_simulation.sh (原始)


+++ start_simulation.sh (修改后)
#!/bin/bash

echo "🚀 启动 JetRover 机器人完整仿真系统..."

# 检查ROS2是否已安装
if ! command -v ros2 &> /dev/null; then
    echo "⚠️  ROS2未检测到，需要先安装ROS2 Humble Hawksbill"
    echo ""
    echo "请按照以下步骤安装ROS2："
    echo ""
    echo "1. 添加ROS2软件源："
    echo "   sudo apt update"
    echo "   sudo apt install -y curl gnupg lsb-release"
    echo "   curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | gpg --dearmor -o /usr/share/keyrings/ros-archive-keyring.gpg"
    echo "   echo 'deb [arch=\$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu \$(lsb_release -cs) main' | sudo tee /etc/apt/sources.list.d/ros2.list"
    echo ""
    echo "2. 安装ROS2 Humble："
    echo "   sudo apt update"
    echo "   sudo apt install -y ros-humble-desktop ros-humble-cv-bridge ros-humble-tf2-tools ros-humble-diagnostic-updater"
    echo ""
    echo "3. 安装额外工具："
    echo "   sudo apt install -y python3-colcon-common-extensions python3-rosdep python3-vcstool"
    echo ""
    echo "4. 安装Gazebo仿真器："
    echo "   sudo apt install -y ros-humble-gazebo-ros ros-humble-gazebo-ros-pkgs ros-humble-gazebo-dev"
    echo ""
    echo "安装完成后，请重新运行此脚本。"
    exit 1
fi

# 设置环境变量
export LIDAR_TYPE=A1
export MACHINE_TYPE=JetRover_Mecanum
export HOST=jetbot
export MASTER=jetbot
export use_sim_time=true

echo "🔧 环境变量已设置:"
echo "   - LIDAR_TYPE=$LIDAR_TYPE"
echo "   - MACHINE_TYPE=$MACHINE_TYPE"
echo "   - HOST=$HOST"
echo "   - MASTER=$MASTER"
echo "   - use_sim_time=$use_sim_time"

# 检查colcon是否可用
if ! command -v colcon &> /dev/null; then
    echo "⚠️  colcon未找到，正在尝试安装..."
    if command -v apt &> /dev/null; then
        sudo apt update
        sudo apt install -y python3-colcon-common-extensions
    else
        echo "❌ 无法自动安装colcon，请手动安装："
        echo "   sudo apt install python3-colcon-common-extensions"
        exit 1
    fi
fi

# 检查工作目录
if [ ! -d "/workspace/install" ]; then
    echo "📦 构建项目..."
    cd /workspace
    colcon build --symlink-install --packages-select \
        jetrover_description \
        jetrover_control \
        jetrover_gazebo \
        jetrover_slam \
        jetrover_navigation \
        jetrover_vision \
        jetrover_interfaces

    if [ $? -ne 0 ]; then
        echo "⚠️  构建失败，尝试构建所有包..."
        colcon build --symlink-install

        if [ $? -ne 0 ]; then
            echo "❌ 构建失败，请检查依赖项"
            exit 1
        fi
    fi
fi

# 源码安装环境
source /workspace/install/setup.bash

echo "✅ 构建成功！"

# 启动机器人模型
echo "🤖 启动机器人模型..."
gnome-terminal --tab --title="Robot Model" -- bash -c "
    source /opt/ros/humble/setup.bash;
    source install/setup.bash;
    ros2 launch jetrover_description display.launch.py;
    exec bash
"

sleep 3

# 启动控制器
echo "🎮 启动控制器..."
gnome-terminal --tab --title="Controller" -- bash -c "
    source /opt/ros/humble/setup.bash;
    source install/setup.bash;
    ros2 launch jetrover_control teleop_keyboard.launch.py;
    exec bash
"

# 启动仿真环境
echo "🌍 启动仿真环境..."
gnome-terminal --tab --title="Simulation" -- bash -c "
    source /opt/ros/humble/setup.bash;
    source install/setup.bash;
    ros2 launch jetrover_gazebo world.launch.py;
    exec bash
"

# 启动SLAM
echo "🗺️ 启动SLAM..."
gnome-terminal --tab --title="SLAM" -- bash -c "
    source /opt/ros/humble/setup.bash;
    source install/setup.bash;
    ros2 launch jetrover_slam slam.launch.py sim:=true;
    exec bash
"

# 启动导航
echo "🧭 启动导航..."
gnome-terminal --tab --title="Navigation" -- bash -c "
    source /opt/ros/humble/setup.bash;
    source install/setup.bash;
    ros2 launch jetrover_navigation navigation.launch.py sim:=true;
    exec bash
"

# 启动视觉系统
echo "👁️ 启动视觉系统..."
gnome-terminal --tab --title="Vision" -- bash -c "
    source /opt/ros/humble/setup.bash;
    source install/setup.bash;
    ros2 launch jetrover_vision vision.launch.py sim:=true;
    exec bash
"

echo "🎉 所有仿真组件已启动！"
echo "💡 提示：您可以使用键盘控制机器人移动，或通过RViz进行可视化操作。"