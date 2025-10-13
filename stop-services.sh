#!/bin/bash

echo "🛑 停止 Superset 测试环境..."

# 停止 Superset
echo "🎨 停止 Superset..."
docker compose down

# 停止测试数据库
echo "📊 停止测试数据库..."
docker compose -f test-data-stack.yml down

echo "✅ 所有服务已停止"
echo "💡 如需重新启动，运行: ./start-services.sh"
