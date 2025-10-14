# ==========================================
# Superset 中文版配置文件
# ==========================================

import os

# 安全配置
SECRET_KEY = os.getenv("SUPERSET_SECRET_KEY", "superset")

# 数据库配置
SQLALCHEMY_DATABASE_URI = "postgresql://superset:superset@db:5432/superset"

# 缓存配置
CACHE_CONFIG = {
    "CACHE_TYPE": "RedisCache",
    "CACHE_DEFAULT_TIMEOUT": 300,
    "CACHE_KEY_PREFIX": "superset_",
    "CACHE_REDIS_HOST": "redis",
    "CACHE_REDIS_PORT": 6379,
    "CACHE_REDIS_DB": 1,
}

# Celery 配置
class CeleryConfig:
    BROKER_URL = "redis://redis:6379/0"
    CELERY_IMPORTS = ("superset.sql_lab", "superset.tasks")
    CELERY_ANNOTATIONS = {"tasks.add": {"rate_limit": "10/s"}}
    CELERY_RESULT_BACKEND = "redis://redis:6379/0"
    CELERY_TASK_SERIALIZER = "json"
    CELERY_RESULT_SERIALIZER = "json"
    CELERY_ACCEPT_CONTENT = ["json"]
    CELERY_TIMEZONE = "Asia/Shanghai"
    CELERY_ENABLE_UTC = True
    CELERY_TASK_PROTOCOL = 1

CELERY_CONFIG = CeleryConfig

# 国际化配置
BABEL_DEFAULT_LOCALE = "zh"
LANGUAGES = {
    "zh": {"flag": "cn", "name": "简体中文"},
    "en": {"flag": "us", "name": "English"},
}

# 时区配置
DEFAULT_TIMEZONE = "Asia/Shanghai"

# 安全设置 (开发环境)
WTF_CSRF_ENABLED = False
TALISMAN_ENABLED = False
CONTENT_SECURITY_POLICY_WARNING = False

# 功能开关
FEATURE_FLAGS = {
    "ENABLE_TEMPLATE_PROCESSING": True,
    "DASHBOARD_CROSS_FILTERS": True,
    "DASHBOARD_NATIVE_FILTERS": True,
    "DASHBOARD_RBAC": True,
}

# 日志配置
LOG_LEVEL = "INFO"

# 文件上传配置
UPLOAD_FOLDER = "/app/uploads"
MAX_CONTENT_LENGTH = 50 * 1024 * 1024  # 50MB

# 数据库连接超时
SQLALCHEMY_ENGINE_OPTIONS = {
    "pool_pre_ping": True,
    "pool_recycle": 300,
    "pool_timeout": 20,
    "max_overflow": 0,
}
