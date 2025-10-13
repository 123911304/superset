# Superset 本地开发环境

这是一个基于 Apache Superset 的本地开发和测试环境，支持多种数据库连接和可视化分析。

## 🚀 快速开始

### 环境要求
- Docker Desktop
- Node.js (用于前端开发)

### 启动服务

```bash
# 一键启动所有服务
./start-services.sh

# 或手动启动
docker compose up -d
```

### 访问地址
- **Superset**: http://localhost:8088
- **用户名**: admin
- **密码**: admin

## 📊 测试数据库

### MySQL 测试数据库
- **主机**: localhost:3307
- **数据库**: testdb
- **用户名**: testuser
- **密码**: testpass

### PostgreSQL 测试数据库
- **主机**: localhost:5433
- **数据库**: testdb
- **用户名**: testuser
- **密码**: testpass

## 🔧 配置说明

### 数据源连接
在 Superset 中添加数据源时，请使用：
- **主机**: `host.docker.internal` (容器内访问宿主机)
- **端口**: 对应数据库端口

### 测试数据
项目包含示例数据：
- **用户表**: 用户基本信息
- **订单表**: 订单交易数据
- **商品表**: 商品信息

## 📁 项目结构

```
superset/
├── docker/                          # Docker 配置文件
│   ├── .env                        # 环境变量 (本地配置)
│   └── pythonpath_dev/             # Python 开发配置
├── test-data-stack.yml             # 测试数据库配置
├── init-data-mysql.sql             # MySQL 测试数据
├── init-data.sql                   # PostgreSQL 测试数据
├── start-services.sh               # 一键启动脚本
├── stop-services.sh                # 停止服务脚本
└── README-CUSTOM.md                # 本说明文件
```

## 🛠️ 开发指南

### 添加新的数据源
1. 修改 `test-data-stack.yml` 添加新的数据库服务
2. 创建对应的初始化脚本
3. 更新启动脚本

### 自定义配置
- 修改 `docker/pythonpath_dev/superset_config.py` 进行高级配置
- 修改 `docker/.env` 调整环境变量

## 🔄 数据持久化

所有数据都保存在 Docker 数据卷中，重启后数据不会丢失：
- MySQL 数据: `superset_mysql_data`
- PostgreSQL 数据: `superset_db_home`
- Redis 缓存: `superset_redis`

## 🚨 注意事项

1. **端口冲突**: 确保端口 8088, 3307, 5433 未被占用
2. **内存要求**: 建议至少 4GB 可用内存
3. **数据备份**: 重要数据请定期备份

## 📞 支持

如有问题，请检查：
1. Docker Desktop 是否正常运行
2. 端口是否被占用
3. 容器日志: `docker compose logs`

## 📝 版本历史

- **v1.0**: 初始版本，支持 MySQL 和 PostgreSQL 测试环境
