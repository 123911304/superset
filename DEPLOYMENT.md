# 🚀 部署指南

## 📋 已完成的工作

### ✅ v1.0 版本特性
- [x] **多数据库支持**: MySQL (3307) + PostgreSQL (5433)
- [x] **示例数据**: 用户、订单、商品表
- [x] **一键启动**: `./start-services.sh`
- [x] **数据持久化**: Docker 数据卷
- [x] **中文界面**: 简体中文语言包
- [x] **安全配置**: 强 SECRET_KEY

## 🔄 Git 管理

### 当前状态
```bash
# 本地提交已完成
git log --oneline -3
# a4ec5dafe2 feat: 添加 Superset 本地开发环境配置 v1.0
```

### 下一步操作
1. **创建个人 GitHub 仓库**:
   ```bash
   # 在 GitHub 创建新仓库: superset-custom
   git remote add origin https://github.com/你的用户名/superset-custom.git
   git push -u origin master
   git push --tags
   ```

2. **或者推送到现有仓库**:
   ```bash
   git remote add origin https://github.com/你的用户名/你的仓库名.git
   git push -u origin master
   git push --tags
   ```

## 📁 项目结构

```
superset/
├── .gitignore                    # Git 忽略文件
├── README-CUSTOM.md             # 自定义说明文档
├── DEPLOYMENT.md                # 部署指南
├── test-data-stack.yml          # 测试数据库配置
├── init-data-mysql.sql          # MySQL 测试数据
├── init-data.sql                # PostgreSQL 测试数据
├── start-services.sh            # 启动脚本
├── stop-services.sh             # 停止脚本
└── docker/
    ├── .env                     # 环境配置 (已排除)
    └── pythonpath_dev/
        └── superset_config.py   # Superset 配置
```

## 🔒 安全说明

### 已排除的敏感文件
- `docker/.env` - 包含 SECRET_KEY 等敏感信息
- `docker-data/` - 本地数据文件
- `*.log` - 日志文件

### 环境配置模板
创建 `docker/.env.example` 作为模板：
```bash
DATABASE_DIALECT=postgresql
DATABASE_USER=superset
DATABASE_PASSWORD=superset
DATABASE_HOST=db
DATABASE_PORT=5432
DATABASE_DB=superset
REDIS_HOST=redis
REDIS_PORT=6379
SUPERSET_LOAD_EXAMPLES=yes
SUPERSET_SECRET_KEY=your-secret-key-here
```

## 🚀 快速部署

### 新环境部署
```bash
# 1. 克隆仓库
git clone https://github.com/你的用户名/superset-custom.git
cd superset-custom

# 2. 复制环境配置
cp docker/.env.example docker/.env
# 编辑 docker/.env 设置 SECRET_KEY

# 3. 启动服务
./start-services.sh

# 4. 访问 Superset
open http://localhost:8088
```

## 📊 数据源配置

### MySQL 连接
- **主机**: `host.docker.internal`
- **端口**: `3307`
- **数据库**: `testdb`
- **用户**: `testuser`
- **密码**: `testpass`

### PostgreSQL 连接
- **主机**: `host.docker.internal`
- **端口**: `5433`
- **数据库**: `testdb`
- **用户**: `testuser`
- **密码**: `testpass`

## 🔄 版本管理

### 标签
- **v1.0**: 初始版本，支持多数据库测试环境

### 分支策略
- **master**: 稳定版本
- **develop**: 开发版本
- **feature/xxx**: 功能分支

## 📞 支持

如有问题，请检查：
1. Docker Desktop 是否运行
2. 端口是否被占用
3. 环境配置是否正确
4. 容器日志: `docker compose logs`

---

**🎉 恭喜！v1.0 版本已准备就绪！**
