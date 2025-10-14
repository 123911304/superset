#!/bin/bash

echo "🛑 停止 Superset 中文版..."

# 停止所有服务
docker compose down

echo "✅ 所有服务已停止"
echo "💡 如需重新启动，运行: ./start.sh"
