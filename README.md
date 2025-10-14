# Superset 中文版 - 本地部署

这是基于 [lutinglt/superset-zh](https://github.com/lutinglt/superset-zh) 的 Apache Superset 中文版本。

## 🎯 特性

- ✅ **完整中文界面** - 基于最新的翻译文件
- ✅ **MySQL 支持** - 包含 MySQL 数据库驱动
- ✅ **PostgreSQL 支持** - 包含 PostgreSQL 数据库驱动
- ✅ **数据持久化** - 使用 Docker 数据卷保存数据
- ✅ **生产就绪** - 包含 Redis 缓存和 Celery 后台任务

## 🚀 快速启动

### 1. 构建并启动服务

```bash
# 构建镜像并启动所有服务
docker compose up -d --build

# 查看服务状态
docker compose ps
```

### 2. 等待初始化完成

```bash
# 查看初始化日志
docker compose logs -f superset-init

# 等待看到 "Admin User admin created" 消息
```

### 3. 访问 Superset

- **URL**: http://localhost:8088
- **用户名**: `admin`
- **密码**: `admin`

## 🔧 配置说明

### 数据库连接

#### MySQL 测试数据库
- **主机**: `host.docker.internal`
- **端口**: `3307`
- **用户名**: `testuser`
- **密码**: `testpass`
- **数据库**: `testdb`

#### PostgreSQL 测试数据库
- **主机**: `host.docker.internal`
- **端口**: `5433`
- **用户名**: `testuser`
- **密码**: `testpass`
- **数据库**: `testdb`

### 配置文件

- `superset_config.py` - Superset 主配置文件
- `docker-compose.yml` - Docker Compose 配置
- `env.example` - 环境变量示例

## 📊 服务架构

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Superset      │    │   PostgreSQL    │    │     Redis       │
│   (Web App)     │◄──►│   (Metadata)    │    │    (Cache)      │
│   Port: 8088    │    │   Port: 5432    │    │   Port: 6379    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │
         ▼
┌─────────────────┐    ┌─────────────────┐
│ Celery Worker   │    │ Celery Beat     │
│ (Background)    │    │ (Scheduler)     │
└─────────────────┘    └─────────────────┘
```

## 🛠️ 常用命令

### 服务管理

```bash
# 启动服务
docker compose up -d

# 停止服务
docker compose down

# 重启服务
docker compose restart

# 查看日志
docker compose logs -f superset
```

### 数据管理

```bash
# 备份数据库
docker compose exec db pg_dump -U superset superset > backup.sql

# 恢复数据库
docker compose exec -T db psql -U superset superset < backup.sql

# 重置管理员密码
docker compose exec superset superset fab reset-password --username admin --password newpassword
```

## 🔍 故障排除

### 1. 服务启动失败

```bash
# 查看详细日志
docker compose logs superset

# 检查数据库连接
docker compose exec superset python -c "
from superset import db
print('Database connection:', db.engine.url)
"
```

### 2. 无法访问界面

```bash
# 检查端口占用
lsof -i :8088

# 检查容器状态
docker compose ps
```

### 3. 数据库连接问题

```bash
# 测试数据库连接
docker compose exec superset python -c "
import psycopg2
conn = psycopg2.connect('postgresql://superset:superset@db:5432/superset')
print('Database connected successfully')
"
```

## 📝 开发说明

### 构建自定义镜像

```bash
# 修改 Dockerfile 后重新构建
docker compose build superset

# 或者构建特定服务
docker compose build --no-cache superset
```

### 翻译文件更新

```bash
# 安装翻译工具依赖
pip install -r requirements.txt

# 生成新的翻译文件
python generate_locales.py
python generate_messages.py

# 重新构建镜像
docker compose build superset
```

## 📄 许可证

本项目基于 Apache License 2.0 许可证开源。

## 🙏 致谢

- [Apache Superset](https://github.com/apache/superset) - 原始项目
- [lutinglt/superset-zh](https://github.com/lutinglt/superset-zh) - 中文翻译项目