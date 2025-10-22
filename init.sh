#!/bin/bash
set -e

# 1️⃣ 创建本地目录
mkdir -p ./data/models

# 2️⃣ 启动一个临时容器来拷贝模型
echo "📦 提取 Photoview 模型文件..."
docker create --name tmp_photoview viktorstrate/photoview:latest > /dev/null

# 3️⃣ 从容器复制出模型文件
docker cp tmp_photoview:/app/data/models ./data/

# 4️⃣ 删除临时容器
docker rm tmp_photoview > /dev/null

echo "✅ 模型文件已复制到 ./data/models"
echo "🚀 现在可以运行: docker compose up -d"
