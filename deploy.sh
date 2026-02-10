#!/bin/bash

# ==============================================================================
# Knot Dashboard 一键部署脚本
# 用于快速部署到 with (腾讯工蜂) GitLab Pages
# ==============================================================================

set -e  # 遇到错误立即退出

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印带颜色的消息
print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

echo ""
echo "======================================"
echo "  Knot Dashboard 部署向导"
echo "======================================"
echo ""

# 1. 检查是否在正确的目录
CURRENT_DIR=$(pwd)
if [[ ! "$CURRENT_DIR" =~ "knot-dashboard-deploy" ]]; then
    print_warning "当前不在项目目录中"
    echo "正在切换到项目目录..."
    cd /Users/mac/Downloads/knot-dashboard-deploy || {
        print_error "无法找到项目目录，请确认路径正确"
        exit 1
    }
fi

print_success "项目目录检查完成"

# 2. 检查必要文件
print_info "检查项目文件..."
if [[ ! -f ".gitlab-ci.yml" ]] || [[ ! -f "public/index.html" ]]; then
    print_error "缺少必要文件，请确认项目完整性"
    exit 1
fi
print_success "项目文件完整"

# 3. 检查 Git 是否已安装
if ! command -v git &> /dev/null; then
    print_error "未安装 Git，请先安装 Git"
    exit 1
fi
print_success "Git 已安装"

# 4. 检查是否已经初始化 Git 仓库
if [[ ! -d ".git" ]]; then
    print_info "初始化 Git 仓库..."
    git init
    print_success "Git 仓库已初始化"
else
    print_info "Git 仓库已存在"
fi

# 5. 配置 Git 用户信息（如果未配置）
GIT_USER_NAME=$(git config user.name 2>/dev/null || echo "")
GIT_USER_EMAIL=$(git config user.email 2>/dev/null || echo "")

if [[ -z "$GIT_USER_NAME" ]] || [[ -z "$GIT_USER_EMAIL" ]]; then
    print_warning "Git 用户信息未配置"
    echo ""
    read -p "请输入您的姓名（例如：Zhang San）: " user_name
    read -p "请输入您的邮箱（例如：zhangsan@tencent.com）: " user_email
    
    git config user.name "$user_name"
    git config user.email "$user_email"
    print_success "Git 用户信息已配置"
else
    print_info "Git 用户: $GIT_USER_NAME <$GIT_USER_EMAIL>"
fi

# 6. 添加和提交文件
print_info "准备提交代码..."
git add .

if git diff --cached --quiet; then
    print_info "没有新的更改需要提交"
else
    git commit -m "🚀 Initial deployment: Knot Dashboard - $(date '+%Y-%m-%d %H:%M:%S')"
    print_success "代码已提交到本地仓库"
fi

# 7. 询问远程仓库地址
echo ""
print_warning "接下来需要配置远程仓库地址"
echo ""
echo "请先在 with 平台创建仓库："
echo "1. 访问：https://git.woa.com/"
echo "2. 点击 'New Project' 创建新项目"
echo "3. 项目名称建议：knot-dashboard"
echo "4. 可见性选择：Internal（推荐）"
echo "5. 创建后复制仓库地址"
echo ""

read -p "是否已经创建好仓库？(y/n): " created_repo

if [[ "$created_repo" != "y" ]] && [[ "$created_repo" != "Y" ]]; then
    print_info "请先创建仓库，然后重新运行此脚本"
    echo ""
    echo "本地代码已准备就绪，下次运行脚本时可以直接推送"
    exit 0
fi

# 8. 添加远程仓库
echo ""
read -p "请输入您的仓库地址（例如：https://git.woa.com/username/knot-dashboard.git）: " repo_url

if [[ -z "$repo_url" ]]; then
    print_error "仓库地址不能为空"
    exit 1
fi

# 检查是否已经添加过 origin
if git remote get-url origin &> /dev/null; then
    print_warning "远程仓库 origin 已存在，正在更新..."
    git remote set-url origin "$repo_url"
else
    git remote add origin "$repo_url"
fi

print_success "远程仓库已配置：$repo_url"

# 9. 推送到远程仓库
echo ""
print_info "准备推送代码到远程仓库..."
echo ""
read -p "确认推送代码？(y/n): " confirm_push

if [[ "$confirm_push" != "y" ]] && [[ "$confirm_push" != "Y" ]]; then
    print_info "已取消推送"
    echo "您可以稍后手动执行：git push -u origin master"
    exit 0
fi

# 检测当前分支名称
CURRENT_BRANCH=$(git branch --show-current)
if [[ -z "$CURRENT_BRANCH" ]]; then
    CURRENT_BRANCH="master"
    git branch -M master
fi

print_info "正在推送到分支：$CURRENT_BRANCH"

# 推送代码
if git push -u origin "$CURRENT_BRANCH"; then
    print_success "代码推送成功！"
    echo ""
    echo "======================================"
    echo "  🎉 部署成功！"
    echo "======================================"
    echo ""
    print_info "GitLab CI/CD 正在自动部署您的 Dashboard..."
    echo ""
    echo "📋 后续步骤："
    echo "1. 访问您的项目页面查看部署状态"
    echo "   ${repo_url%.git}"
    echo ""
    echo "2. 点击 'CI/CD > Pipelines' 查看部署进度"
    echo ""
    echo "3. 部署完成后，在 'Settings > Pages' 获取访问链接"
    echo "   通常格式为：https://username.git.woa.com/knot-dashboard"
    echo ""
    echo "4. 等待约 1-2 分钟即可访问您的 Dashboard"
    echo ""
    print_success "祝您使用愉快！"
    echo ""
else
    print_error "推送失败"
    echo ""
    echo "可能的原因："
    echo "1. 仓库地址不正确"
    echo "2. 没有推送权限"
    echo "3. 需要身份验证"
    echo ""
    echo "解决方案："
    echo "1. 确认仓库地址正确"
    echo "2. 使用 SSH 方式推送（配置 SSH 密钥）"
    echo "3. 检查网络连接"
    echo ""
    exit 1
fi
