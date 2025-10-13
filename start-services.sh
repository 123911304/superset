#!/bin/bash

echo "🚀 启动 Superset 测试环境..."

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker 未运行，请先启动 Docker Desktop"
    exit 1
fi

echo "✅ Docker 正在运行"

# 启动测试数据库
echo "📊 启动测试数据库..."
docker compose -f test-data-stack.yml up -d mysql
docker compose -f test-data-stack.yml up -d postgres

# 等待数据库启动
echo "⏳ 等待数据库启动..."
sleep 10

# 启动 Superset
echo "🎨 启动 Superset..."
docker compose up -d

# 等待 Superset 启动
echo "⏳ 等待 Superset 启动..."
sleep 30

# 检查服务状态
echo "🔍 检查服务状态..."
docker compose ps

echo ""
echo "🎉 服务启动完成！"
echo "📊 Superset: http://localhost:8088 (admin/admin)"
echo "🗄️  MySQL: localhost:3307 (testuser/testpass)"
echo "🗄️  PostgreSQL: localhost:5433 (testuser/testpass)"
echo ""
echo "💡 如需停止服务，运行: ./stop-services.sh"
