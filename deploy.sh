#!/bin/bash

# NanoClaw vs OpenClaw vs EasyClaw 网站部署脚本

echo "================================"
echo "  Claw Comparison 部署工具"
echo "================================"
echo ""

# 检查是否安装git
if ! command -v git &> /dev/null; then
    echo "错误: 未安装 git"
    exit 1
fi

# 选择部署平台
echo "选择部署平台:"
echo "1) GitHub Pages (免费)"
echo "2) Vercel (免费,推荐)"
echo "3) Netlify (免费)"
echo "4) 仅初始化Git仓库"
echo ""
read -p "请选择 (1-4): " choice

case $choice in
    1)
        echo ""
        echo "GitHub Pages 部署流程:"
        echo "1. 请先在 GitHub 创建一个新仓库"
        read -p "输入你的 GitHub 用户名: " username
        read -p "输入仓库名称: " repo

        # 初始化git
        git init
        git add .
        git commit -m "Initial commit: NanoClaw vs OpenClaw vs EasyClaw comparison"
        git branch -M main
        git remote add origin "https://github.com/$username/$repo.git"

        echo ""
        echo "准备推送到GitHub..."
        git push -u origin main

        echo ""
        echo "✓ 代码已推送到 GitHub"
        echo ""
        echo "下一步:"
        echo "1. 访问 https://github.com/$username/$repo/settings/pages"
        echo "2. 在 'Source' 下选择 'main' 分支"
        echo "3. 点击 'Save'"
        echo "4. 你的网站将在几分钟内部署到:"
        echo "   https://$username.github.io/$repo/"
        ;;

    2)
        echo ""
        echo "Vercel 部署流程:"

        # 检查是否安装vercel CLI
        if ! command -v vercel &> /dev/null; then
            echo "正在安装 Vercel CLI..."
            npm install -g vercel
        fi

        # 初始化git
        if [ ! -d .git ]; then
            git init
            git add .
            git commit -m "Initial commit: NanoClaw vs OpenClaw vs EasyClaw comparison"
        fi

        echo ""
        echo "开始部署到 Vercel..."
        vercel --prod

        echo ""
        echo "✓ 部署完成!"
        echo "你的网站已上线"
        ;;

    3)
        echo ""
        echo "Netlify 部署流程:"

        # 检查是否安装netlify CLI
        if ! command -v netlify &> /dev/null; then
            echo "正在安装 Netlify CLI..."
            npm install -g netlify-cli
        fi

        # 初始化git
        if [ ! -d .git ]; then
            git init
            git add .
            git commit -m "Initial commit: NanoClaw vs OpenClaw vs EasyClaw comparison"
        fi

        echo ""
        echo "开始部署到 Netlify..."
        netlify deploy --prod

        echo ""
        echo "✓ 部署完成!"
        ;;

    4)
        echo ""
        echo "初始化 Git 仓库..."

        if [ -d .git ]; then
            echo "Git 仓库已存在"
        else
            git init
            git add .
            git commit -m "Initial commit: NanoClaw vs OpenClaw vs EasyClaw comparison"
            echo "✓ Git 仓库初始化完成"
        fi

        echo ""
        echo "下一步:"
        echo "1. 在 GitHub/GitLab 创建远程仓库"
        echo "2. 运行: git remote add origin <your-repo-url>"
        echo "3. 运行: git push -u origin main"
        ;;

    *)
        echo "无效选择"
        exit 1
        ;;
esac

echo ""
echo "================================"
echo "  部署流程完成!"
echo "================================"
echo ""
echo "SEO优化建议:"
echo "1. 更新 index.html 中的域名链接"
echo "2. 添加 Google Analytics 跟踪代码"
echo "3. 在 Google Search Console 提交 sitemap"
echo "4. 添加图片: og-image.jpg, favicon.png 等"
echo ""
