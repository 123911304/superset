#!/bin/bash

echo "🚀 启动 Superset 中文版..."

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker 未运行，请先启动 Docker Desktop"
    exit 1
fi

echo "✅ Docker 正在运行"

# 构建并启动服务
echo "🔨 构建并启动服务..."
docker compose up -d --build

# 等待服务启动
echo "⏳ 等待服务启动..."
sleep 30

# 检查服务状态
echo "🔍 检查服务状态..."
docker compose ps

echo ""
echo "🎉 Superset 中文版启动完成！"
echo "📊 访问地址: http://localhost:8088"
echo "👤 用户名: admin"
echo "🔑 密码: admin"
echo ""
echo "💡 如需停止服务，运行: ./stop.sh"
echo "📋 查看日志，运行: docker compose logs -f"
