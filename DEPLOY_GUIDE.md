# 部署指南

项目已准备就绪,所有文件已提交到Git。

## 快速部署选项

### 选项1: Vercel (推荐,最简单)

**通过Vercel Web界面部署:**

1. 访问 https://vercel.com
2. 点击 "Add New" -> "Project"
3. 导入这个Git仓库,或者:
   - 将 `/workspace/group/claw-comparison` 文件夹上传到GitHub
   - 在Vercel连接你的GitHub仓库

**通过命令行部署:**

```bash
# 安装Vercel CLI
npm i -g vercel

# 在项目目录运行
cd /workspace/group/claw-comparison
vercel login
vercel --prod
```

部署后Vercel会给你一个URL,类似: `https://claw-comparison.vercel.app`

### 选项2: GitHub Pages (免费)

1. 在GitHub创建新仓库 (例如: `claw-comparison`)

2. 推送代码:
```bash
cd /workspace/group/claw-comparison
git remote add origin https://github.com/你的用户名/claw-comparison.git
git branch -M main
git push -u origin main
```

3. 在GitHub仓库设置中:
   - 进入 Settings -> Pages
   - Source: 选择 `main` 分支
   - 点击 Save

4. 几分钟后访问: `https://你的用户名.github.io/claw-comparison/`

### 选项3: Netlify

**拖拽部署 (最简单):**

1. 访问 https://app.netlify.com/drop
2. 将 `/workspace/group/claw-comparison` 整个文件夹拖进去
3. 完成!

**CLI部署:**

```bash
npm install -g netlify-cli
cd /workspace/group/claw-comparison
netlify login
netlify deploy --prod
```

### 选项4: Cloudflare Pages

1. 访问 https://pages.cloudflare.com
2. 连接GitHub仓库 (先推送到GitHub)
3. 选择仓库和分支
4. 构建设置留空 (静态网站)
5. 部署

## 部署后的SEO配置

### 1. 更新域名

如果使用自定义域名,编辑 `index.html` 和 `sitemap.xml`,将所有 `yourdomain.com` 替换为你的实际域名。

### 2. Google Search Console

1. 访问 https://search.google.com/search-console
2. 添加网站
3. 验证所有权
4. 提交sitemap: `https://你的域名/sitemap.xml`

### 3. 添加Google Analytics (可选)

在 `index.html` 的 `<head>` 部分添加:

```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-XXXXXXXXXX"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'G-XXXXXXXXXX');
</script>
```

### 4. 添加图片 (提升SEO)

建议添加以下图片:

- `og-image.jpg` (1200x630px) - 社交媒体分享图
- `favicon.png` - 网站图标
- `logo.png` - Logo

## 文件说明

- `index.html` - 主页面,包含完整的SEO优化
- `article.md` - Markdown格式文章,可用于博客平台
- `sitemap.xml` - 搜索引擎爬虫地图
- `robots.txt` - 爬虫规则
- `vercel.json` - Vercel配置
- `deploy.sh` - 自动化部署脚本

## 推广建议

1. **社交媒体分享**
   - Reddit: r/programming, r/artificial
   - Hacker News
   - Twitter/X
   - LinkedIn

2. **技术社区**
   - Dev.to
   - Medium
   - Hashnode

3. **GitHub**
   - 在相关项目Issue中分享
   - 在讨论区提及

4. **论坛**
   - Stack Overflow
   - 相关技术论坛

## 监控

部署后使用这些工具监控:

- Google Search Console: 搜索表现
- Google Analytics: 流量分析
- PageSpeed Insights: 性能评分
- Vercel Analytics: 访问统计 (如用Vercel)

## 需要帮助?

查看 `README.md` 获取更多详细信息。
