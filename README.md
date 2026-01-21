--- README.md (原始)


+++ README.md (修改后)
# JetRover机器人项目 - 完整软件仿真版

## 项目简介
这是一个基于ROS2的开源JetRover机器人项目，支持完整的软件仿真，无需硬件连接即可进行开发和测试。项目采用时间同步仿真架构，提供SLAM建图、自主导航、计算机视觉等完整功能。

## 功能特性
- ✅ 机器人3D模型显示
- ✅ 激光雷达仿真
- ✅ IMU数据仿真
- ✅ 深度相机仿真
- ✅ SLAM建图仿真
- ✅ 自主导航仿真
- ✅ 运动控制仿真
- ✅ 手势识别仿真
- ✅ 物体跟踪仿真
- ✅ 路径规划仿真

## 项目结构
```
/workspace/
├── src/                      # ROS2源码包
│   ├── jetrover_description/ # 机器人URDF描述
│   ├── jetrover_control/     # 控制接口
│   ├── jetrover_gazebo/      # Gazebo仿真
│   ├── jetrover_slam/        # SLAM建图
│   ├── jetrover_navigation/  # 导航系统
│   ├── jetrover_vision/      # 计算机视觉
│   └── jetrover_interfaces/  # 接口定义
├── README.md                 # 项目概述
├── SIMULATION_GUIDE.md       # 仿真系统指南
├── start_simulation.sh       # 一键启动脚本
├── launch_all_simulations.sh # 启动所有仿真组件
└── control_robot_sim.sh      # 机器人控制脚本
```

## 快速开始

### 1. 安装ROS2 Humble（如果尚未安装）
```bash
# 添加ROS2软件源
sudo apt update
sudo apt install -y curl gnupg lsb-release
curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | gpg --dearmor -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/ros2.list

# 安装ROS2 Humble
sudo apt update
sudo apt install -y ros-humble-desktop ros-humble-cv-bridge ros-humble-tf2-tools ros-humble-diagnostic-updater
sudo apt install -y python3-colcon-common-extensions python3-rosdep python3-vcstool
sudo apt install -y ros-humble-gazebo-ros ros-humble-gazebo-ros-pkgs ros-humble-gazebo-dev
```

### 2. 构建项目
```bash
cd /workspace
colcon build --symlink-install --packages-select \
    jetrover_description \
    jetrover_control \
    jetrover_gazebo \
    jetrover_slam \
    jetrover_navigation \
    jetrover_vision \
    jetrover_interfaces
source install/setup.bash
```

### 3. 启动仿真（选择任一方式）

**方式一：一键启动（推荐）**
```bash
./start_simulation.sh
```

**方式二：启动所有仿真组件**
```bash
./launch_all_simulations.sh
```

## 机器人控制
使用以下命令控制机器人运动：
- 前进：`ros2 topic pub /cmd_vel geometry_msgs/Twist "{linear: {x: 0.2}, angular: {z: 0.2}}"`
- 或使用控制脚本：`./control_robot_sim.sh move_forward`

## 环境变量配置
- `LIDAR_TYPE=A1` - 激光雷达类型
- `MACHINE_TYPE=JetRover_Mecanum` - 机器人类型
- `use_sim_time=true` - 使用仿真时间

## 详细文档
请参考`SIMULATION_GUIDE.md`获取完整的仿真系统使用指南。

## 仿真架构
本项目采用基于ROS2的时间同步仿真模式，通过以下方式实现完全的软件仿真：
- 使用仿真时间 (`use_sim_time=true`)
- 虚拟传感器数据（激光雷达、IMU、深度相机）
- 机器人状态模拟
- 运动控制模拟

现在您已经拥有了完整的软件仿真能力，无需任何硬件设备即可开发和测试JetRover机器人的各项功能。