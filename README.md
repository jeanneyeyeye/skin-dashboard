# Knot Dashboard - 洛天依主题装扮数据分析

这是一个基于 TDesign 和 ECharts 构建的数据可视化看板，用于展示洛天依主题装扮的运营数据分析。

## 📊 功能特点

- **关键指标卡片**：展示总曝光UV、总付费金额、点击率等核心指标
- **趋势图表**：曝光UV趋势、付费金额趋势、转化漏斗、转化率对比
- **数据表格**：近期详细数据明细
- **低饱和度配色**：采用灰蓝、灰绿、米色系配色方案，视觉舒适

## 🚀 快速部署到 GitLab Pages

### 1. 创建 GitLab 仓库

在 with 平台（腾讯工蜂）创建新仓库：
- 访问：https://git.woa.com/
- 点击 "New Project"
- 输入项目名称：`knot-dashboard`
- 设置可见性：Private 或 Internal
- 点击 "Create project"

### 2. 推送代码到仓库

在终端执行以下命令：

```bash
# 进入项目目录
cd /Users/mac/Downloads/knot-dashboard-deploy

# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交代码
git commit -m "Initial commit: Dashboard deployment"

# 添加远程仓库（替换为您的仓库地址）
git remote add origin https://git.woa.com/your-username/knot-dashboard.git

# 推送到远程仓库
git push -u origin master
```

**注意**：将 `your-username/knot-dashboard` 替换为您实际的仓库地址

### 3. 自动部署

推送代码后，GitLab CI/CD 会自动触发部署流程：
1. GitLab Runner 会读取 `.gitlab-ci.yml` 配置
2. 自动构建并发布 `public` 目录到 Pages
3. 部署完成后，在项目页面的 **Settings > Pages** 查看访问链接

### 4. 访问 Dashboard

部署成功后，您可以通过以下 URL 访问：

```
https://your-username.git.woa.com/knot-dashboard
```

或者在项目的 **Settings > Pages** 页面找到具体的访问地址。

## 📁 项目结构

```
knot-dashboard-deploy/
├── .gitlab-ci.yml          # GitLab CI/CD 配置文件
├── README.md               # 项目说明文档（本文件）
└── public/
    └── index.html          # Dashboard 主页面
```

## 🛠️ 技术栈

- **TDesign**：腾讯开源的企业级设计系统
- **ECharts**：强大的可视化图表库
- **GitLab Pages**：静态网站托管服务

## 📝 数据来源

数据来源：`knot-内容总看板分析.xlsx`  
时间范围：2025-12-11 至 2026-01-29  
数据类型：洛天依主题装扮运营数据

## 🔄 更新 Dashboard

如需更新数据或样式：
1. 修改 `public/index.html` 文件
2. 提交并推送更改：
   ```bash
   git add public/index.html
   git commit -m "Update dashboard data"
   git push
   ```
3. GitLab Pages 会自动重新部署

## ⚙️ 配置说明

### .gitlab-ci.yml 配置详解

- **stages**：定义部署阶段
- **pages job**：Pages 部署任务
- **artifacts**：指定要发布的目录（必须是 `public`）
- **only**：仅在 main/master 分支触发部署

### 自定义域名（可选）

如需配置自定义域名：
1. 在项目 **Settings > Pages** 页面
2. 点击 "New Domain"
3. 输入您的域名并验证
4. 配置 DNS CNAME 记录

## 🔒 访问权限

- **Private 项目**：仅项目成员可访问 Pages
- **Internal 项目**：公司内部员工可访问
- **Public 项目**：所有人可访问

可在项目 **Settings > General > Visibility** 修改。

## 📞 技术支持

如有问题，请参考：
- [GitLab Pages 官方文档](https://docs.gitlab.com/ee/user/project/pages/)
- [腾讯工蜂（with）使用指南](https://iwiki.woa.com/pages/viewpage.action?pageId=xxx)

---

**生成时间**：2026-02-10  
**生成工具**：JeanneOC (Jeanne's OpenClaw Assistant)
