# 🌏 Superset 中文汉化指南

## ✅ 已完成的汉化配置

### **自动汉化**
Superset 已经配置为默认使用**简体中文**界面：

```python
# docker/pythonpath_dev/superset_config.py
BABEL_DEFAULT_LOCALE = "zh"  # 默认简体中文

LANGUAGES = {
    "en": {"flag": "us", "name": "English"},
    "zh": {"flag": "cn", "name": "简体中文"},
    "zh_TW": {"flag": "tw", "name": "繁體中文"},
}
```

## 🔄 如何切换语言

### **方法一：界面切换（推荐）**
1. 登录 Superset
2. 点击**右上角用户头像**
3. 在下拉菜单中可以看到语言选项
4. 选择 **"简体中文"** 或 **"繁體中文"**
5. 刷新页面

### **方法二：用户设置**
1. 登录后点击右上角用户名
2. 进入 **"Profile"** 或 **"个人资料"**
3. 在语言设置中选择 **"简体中文"**
4. 保存设置

### **方法三：浏览器语言**
Superset 会自动检测浏览器语言：
- 如果浏览器设置为中文，Superset 会优先使用中文
- Chrome: 设置 → 语言 → 添加"中文（简体）"并置顶
- Firefox: 首选项 → 语言 → 添加"中文（简体）"

## 📊 汉化覆盖范围

### ✅ **已汉化的部分**
- ✅ **主界面菜单**: 仪表板、图表、数据集、SQL 实验室
- ✅ **数据源管理**: 数据库、表、列
- ✅ **图表类型**: 所有图表类型名称
- ✅ **设置界面**: 用户、角色、权限
- ✅ **错误提示**: 常见错误信息
- ✅ **日期时间**: 日期格式、时间选择器

### ⚠️ **部分未汉化**
- ⚠️ 部分技术术语（如 SQL、API）保持英文
- ⚠️ 数据库字段名（取决于你的数据）
- ⚠️ 自定义标签和描述（需要手动翻译）

## 🛠️ 验证汉化是否生效

### **检查步骤**
1. **访问**: http://localhost:8088
2. **登录**: admin / admin
3. **检查界面**: 应该显示中文
4. **如果仍是英文**: 
   - 清除浏览器缓存
   - 按 `Ctrl + Shift + R` (Windows) 或 `Cmd + Shift + R` (Mac) 强制刷新
   - 检查右上角语言设置

### **测试命令**
```bash
# 检查容器中的语言文件
docker exec superset_app ls -la /app/superset/translations/zh/

# 查看配置
docker exec superset_app python -c "from superset.config import *; print('BABEL_DEFAULT_LOCALE:', BABEL_DEFAULT_LOCALE)"

# 重启服务
docker compose restart superset
```

## 🎯 常见问题

### **Q1: 界面仍然是英文？**
**解决方案**:
```bash
# 1. 清除浏览器缓存
# 2. 重启 Superset
docker compose restart superset

# 3. 强制刷新页面 (Ctrl + Shift + R)
```

### **Q2: 部分界面中文，部分英文？**
**说明**: 
- 这是正常的，Superset 的翻译覆盖率约 80-90%
- 技术术语（SQL、API、JSON 等）通常保持英文
- 可以在社区贡献更多翻译

### **Q3: 想切换回英文？**
**解决方案**:
```bash
# 修改配置文件
# docker/pythonpath_dev/superset_config.py
BABEL_DEFAULT_LOCALE = "en"

# 重启服务
docker compose restart superset
```

### **Q4: 日期格式还是英文？**
**解决方案**:
可以在配置文件中添加：
```python
# 中文日期格式
D3_FORMAT = {
    "decimal": ".",
    "thousands": ",",
    "grouping": [3],
    "currency": ["¥", ""],
}
```

## 📚 支持的语言

Superset 官方支持的语言：
- 🇨🇳 **简体中文** (zh)
- 🇹🇼 **繁体中文** (zh_TW)
- 🇺🇸 **英语** (en)
- 🇯🇵 **日语** (ja)
- 🇰🇷 **韩语** (ko)
- 🇪🇸 **西班牙语** (es)
- 🇫🇷 **法语** (fr)
- 🇩🇪 **德语** (de)
- 🇷🇺 **俄语** (ru)
- ...更多

## 🔧 高级配置

### **自定义翻译**
如果想修改或添加翻译：

1. **查看翻译文件**:
```bash
docker exec superset_app cat /app/superset/translations/zh/LC_MESSAGES/messages.po
```

2. **贡献翻译**:
- 访问: https://github.com/apache/superset
- 翻译文件位于: `superset/translations/zh/`
- 使用工具: Poedit 或文本编辑器

### **强制所有用户使用中文**
在 `superset_config.py` 中添加：
```python
# 禁用语言选择器，强制使用中文
LANGUAGES = {
    "zh": {"flag": "cn", "name": "简体中文"},
}
```

## 📝 汉化后的界面示例

登录后你会看到：
- **首页**: "欢迎使用 Apache Superset"
- **菜单**:
  - 仪表板
  - 图表
  - 数据集
  - SQL 实验室
  - 数据
  - 设置
- **按钮**: "创建"、"编辑"、"删除"、"保存"
- **图表类型**: "柱状图"、"折线图"、"饼图"、"表格"等

## 🎉 总结

✅ **已完成**:
- 配置默认语言为简体中文
- 支持简体中文、繁体中文、英语切换
- 重启服务应用配置

🚀 **下一步**:
1. 访问 http://localhost:8088
2. 登录并检查界面语言
3. 如需调整，点击右上角切换语言
4. 清除缓存并强制刷新

**现在 Superset 应该已经是中文界面了！** 🎊
