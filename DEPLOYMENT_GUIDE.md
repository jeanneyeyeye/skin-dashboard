# 部署到 with GitLab Pages 的快速操作指南

## 📋 前置准备

1. ✅ 您已有 with（腾讯工蜂）账号
2. ✅ 已安装 Git 工具
3. ✅ 项目文件已准备完毕

---

## 🚀 一键部署脚本

### 方法一：使用自动化脚本（推荐）

复制以下命令到终端执行：

```bash
cd /Users/mac/Downloads/knot-dashboard-deploy

# 初始化 Git 仓库
git init

# 配置 Git 用户信息（如果尚未配置）
git config user.name "Your Name"
git config user.email "your.email@tencent.com"

# 添加所有文件
git add .

# 提交代码
git commit -m "🚀 Initial deployment: Knot Dashboard"

# 添加远程仓库（⚠️ 请先在 with 创建仓库，然后替换下方 URL）
# git remote add origin https://git.woa.com/your-username/knot-dashboard.git

# 推送代码
# git push -u origin master

echo "✅ 本地仓库已初始化并提交完成！"
echo "📌 下一步："
echo "1. 访问 https://git.woa.com 创建新项目"
echo "2. 复制项目的 Git URL"
echo "3. 执行以下命令推送代码："
echo "   git remote add origin <您的仓库URL>"
echo "   git push -u origin master"
```

---

## 📝 详细步骤

### 步骤 1：在 with 创建仓库

1. 访问：https://git.woa.com/
2. 点击右上角 **"New Project"** 或 **"新建项目"**
3. 填写项目信息：
   - **项目名称**：`knot-dashboard`
   - **项目描述**：洛天依主题装扮数据分析看板
   - **可见性**：选择 `Internal`（推荐）或 `Private`
4. **取消勾选** "Initialize repository with a README"
5. 点击 **"Create project"** 创建

### 步骤 2：获取仓库地址

创建成功后，页面会显示类似以下的 Git 地址：

```
https://git.woa.com/your-username/knot-dashboard.git
```

或者使用 SSH 地址：

```
git@git.woa.com:your-username/knot-dashboard.git
```

**复制此地址，稍后会用到！**

### 步骤 3：推送代码

在终端执行：

```bash
cd /Users/mac/Downloads/knot-dashboard-deploy

# 如果还没有初始化（上面脚本已执行则跳过）
git init
git add .
git commit -m "🚀 Initial deployment: Knot Dashboard"

# 添加远程仓库（替换为您的实际地址）
git remote add origin https://git.woa.com/your-username/knot-dashboard.git

# 推送到远程
git push -u origin master
```

**如果遇到 master/main 分支名称问题：**

```bash
# 检查当前分支名称
git branch

# 如果是 main 分支，执行：
git push -u origin main

# 或者重命名为 master：
git branch -M master
git push -u origin master
```

### 步骤 4：等待自动部署

推送成功后：

1. 访问您的项目页面：`https://git.woa.com/your-username/knot-dashboard`
2. 点击左侧菜单 **"CI/CD" > "Pipelines"**（或 "流水线"）
3. 您会看到一个正在运行的 Pipeline（状态为 `running` 或 `passed`）
4. 等待约 1-2 分钟，直到状态变为 ✅ **passed**

### 步骤 5：获取访问链接

部署成功后，获取 Pages 地址：

1. 在项目页面，点击左侧菜单 **"Settings" > "Pages"**（或 "设置 > Pages"）
2. 页面上方会显示您的 Dashboard 访问地址，格式类似：
   ```
   https://your-username.git.woa.com/knot-dashboard
   ```
3. 点击链接即可访问您的 Dashboard！

---

## 🎯 一键执行命令汇总

```bash
# 1. 进入项目目录
cd /Users/mac/Downloads/knot-dashboard-deploy

# 2. 初始化 Git
git init

# 3. 配置用户信息（首次使用 Git 需要）
git config user.name "Your Name"
git config user.email "your.email@tencent.com"

# 4. 添加文件
git add .

# 5. 提交
git commit -m "🚀 Initial deployment: Knot Dashboard"

# 6. 添加远程仓库（⚠️ 替换为您的实际地址）
git remote add origin https://git.woa.com/your-username/knot-dashboard.git

# 7. 推送
git push -u origin master
```

---

## ❓ 常见问题

### Q1: 推送时提示身份验证失败

**解决方案**：
- 使用 HTTPS 方式需要输入 with 账号密码
- 或者配置 SSH 密钥：
  1. 生成密钥：`ssh-keygen -t rsa -C "your.email@tencent.com"`
  2. 复制公钥：`cat ~/.ssh/id_rsa.pub`
  3. 在 with 的 **Settings > SSH Keys** 添加公钥
  4. 使用 SSH 地址推送

### Q2: Pipeline 失败

**检查步骤**：
1. 确认 `.gitlab-ci.yml` 文件在项目根目录
2. 确认 `public/index.html` 文件存在
3. 查看 Pipeline 日志获取详细错误信息

### Q3: Pages 地址打不开

**可能原因**：
1. Pipeline 还未完成（等待几分钟）
2. 项目可见性为 Private，需要登录才能访问
3. 可以在 **Settings > Pages** 查看具体错误信息

### Q4: 想更新 Dashboard 数据

**更新步骤**：
```bash
cd /Users/mac/Downloads/knot-dashboard-deploy

# 修改 public/index.html 文件后

git add public/index.html
git commit -m "📊 Update dashboard data"
git push
```

---

## 📞 需要帮助？

如果遇到问题：
1. 检查 Pipeline 日志：项目页面 > CI/CD > Pipelines > 点击具体 Pipeline
2. 查看 Pages 状态：Settings > Pages
3. 参考 GitLab Pages 文档：https://docs.gitlab.com/ee/user/project/pages/

---

**准备就绪！现在可以开始部署了！** 🚀
