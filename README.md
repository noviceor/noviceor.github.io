# Wenshuo Zhang · Academic Pages

英文主页使用 [Academic Pages](https://github.com/academicpages/academicpages.github.io) 模板，保留原项目的 MIT 许可。站点地址按 GitHub 账号 `noviceor` 配置。当前目录包含网站源码，公开发布需要单独推送。

## 日常维护

| 内容 | 修改位置 |
| --- | --- |
| 英文简介、研究方向 | `_pages/about.md` |
| 最新动态 | 在 `_data/news.yml` 顶部新增日期和英文内容，只有年份时填四位数。支持 Markdown 链接和加粗 |
| 署名、单位、邮箱、Google Scholar、GitHub | `_config.yml` 中的 `author` |
| 头像 | 当前为 `images/wenshuo-zhang.png`。修改 `author.avatar` 可换图，圆形取景由 `assets/css/main.scss` 的 `.profile-photo` 控制 |
| 论文 | 在 `_publications/` 下为每篇论文建一个 Markdown 文件。首页自动展示最近三篇 |
| 项目 | 在 `_portfolio/` 下添加含 `title` 的 Markdown 文件 |
| 简历 | 添加可公开的 `files/cv.pdf`，注意文件名大小写 |
| 导航 | `_data/navigation.yml` |

论文、项目和简历在没有内容时隐藏。模板自带的样例归档于本机的 `local/template/`，该目录不纳入 Git 和网站构建。放进 `files/` 的资料发布后可公开访问。

### 新增论文

在 `_publications/` 下按 `ursnet.md` 或 `doris.md` 的结构填写。分类可用 `manuscripts`、`preprints`、`conferences` 和 `books`。按原文顺序填写作者，主页会加粗与你的署名完全一致的名字。标题直接链接论文原页。BibTeX 文件放在 `files/`，没有文件时可省略 `bibtexurl`。

把网络结构图放到 `images/publications/`。用 `badge` 写刊物简称，`figure` 填图片路径，`figure_label` 写图名。点击缩略图会打开大图，按 Esc 关闭。DORIS 使用 [arXiv v2 第 3 图](https://arxiv.org/html/2610.17991v2#S3.F3)，URsNet 使用作者提供的原图。

```yaml
---
title: "Paper title"
category: conferences
year: 2026
authors: [Wenshuo Zhang, Another Author]
venue: "Conference name"
paperurl: "https://example.org/paper"
bibtexurl: "/files/short-title.bib"
---
```

## 预览与发布

这份本地工作区的 `local/preview/index.html` 可直接打开。它是生成时的快照，修改源码后需要重新构建。使用 Ruby 3.3、Bundler 和 Node.js 时，在项目根目录运行以下命令可实时预览。Windows 上建议使用带 Devkit 的 RubyInstaller。

```sh
bundle install
npm install
npm run build:js
bundle exec jekyll serve --host 127.0.0.1
```

使用 GitHub Pages 发布时，在 GitHub 创建空仓库 `noviceor/noviceor.github.io`，将本项目的 `main` 分支推送到该仓库。在仓库的 **Settings → Pages → Build and deployment → Source** 选择 **GitHub Actions**。若首次推送时尚未启用 Pages，可在 **Actions → Deploy academic homepage → Run workflow** 手动启动一次。工作流成功后访问 `https://noviceor.github.io/`。

本地的 `upstream` 指向模板原仓库。个人站点应使用自己的 `origin`。如更换 GitHub 账号，同时更新 `_config.yml` 中的 `url`、`repository`、`author.github` 以及 `_data/navigation.yml` 中的 GitHub 链接。
