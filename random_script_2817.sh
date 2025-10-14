#!/bin/bash
# 获取当前用户名
USERNAME=$(whoami)
echo "当前用户是: $USERNAME"

# 获取当前用户的详细信息 (可选)
echo "详细用户信息:"
id $USERNAME