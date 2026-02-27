# 推送到GitHub步骤

## 第一步: 在GitHub创建仓库

1. 访问 https://github.com/new
2. 仓库名称: `claw-comparison`
3. 描述: `NanoClaw vs OpenClaw vs EasyClaw: 2026 AI Agent框架深度对比`
4. 选择 Public (公开)
5. **不要**勾选 "Add a README file"
6. 点击 "Create repository"

## 第二步: 推送代码

在你的终端运行以下命令:

```bash
cd /workspace/group/claw-comparison

# 添加远程仓库
git remote add origin https://github.com/yyyhakuna/claw-comparison.git

# 重命名分支为main
git branch -M main

# 推送代码
git push -u origin main
```

如果要求输入用户名和密码:
- 用户名: `yyyhakuna`
- 密码: 使用你的Personal Access Token (不是GitHub密码)

## 第三步: 启用GitHub Pages

1. 进入仓库页面: https://github.com/yyyhakuna/claw-comparison
2. 点击 Settings (设置)
3. 左侧菜单找到 Pages
4. 在 "Source" 下:
   - 选择分支: `main`
   - 文件夹: `/ (root)`
5. 点击 Save

## 第四步: 等待部署

几分钟后,你的网站将在以下地址上线:
**https://yyyhakuna.github.io/claw-comparison/**

## 第五步: 配置自定义域名 (可选)

如果你有自己的域名:

1. 在域名DNS设置中添加CNAME记录:
   - 类型: CNAME
   - 名称: www (或你想要的子域名)
   - 值: yyyhakuna.github.io

2. 回到GitHub Pages设置:
   - 在 "Custom domain" 输入你的域名
   - 点击 Save
   - 等待DNS检查通过

## 部署后优化

### 更新域名链接

编辑 `index.html` 和 `sitemap.xml`,将所有 `yourdomain.com` 替换为:
- `yyyhakuna.github.io/claw-comparison` (GitHub Pages)
- 或你的自定义域名

### 提交到Google Search Console

1. 访问 https://search.google.com/search-console
2. 添加属性: `https://yyyhakuna.github.io/claw-comparison/`
3. 验证所有权
4. 提交sitemap: `https://yyyhakuna.github.io/claw-comparison/sitemap.xml`

---

如果遇到问题,检查:
- Git是否正确配置
- Personal Access Token是否有repo权限
- 网络连接是否正常
