#!/usr/bin/env bash
set -e

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y \
  build-essential make cmake git curl unzip \
  gcc-arm-none-eabi gdb-multiarch openocd python3 python3-pip

# 你可以在这里安装项目需要的额外工具或Python包
# pip3 install -U some-package

echo "✅ Toolchain ready."
arm-none-eabi-gcc --version || true
openocd --version || true
