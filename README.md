# 隐私政策（GitHub Pages 托管源）

本目录是 **AI Local Translator** 隐私政策的 GitHub Pages 发布源。

## 发布步骤
1. 在 GitHub 新建一个仓库（如 `ai-translator-privacy`）。
2. 把本目录里的 `index.html` 与 `.nojekyll` 推到仓库根目录（建议仓库根，文件名保持 `index.html`）。
3. 仓库 Settings → Pages → Build and deployment：
   - Source 选 **Deploy from a branch**
   - Branch 选 `main`（或你推送的分支），目录选 `/ (root)`
   - 保存后等待约 1 分钟，GitHub 会给出页面地址。
4. 公开访问地址形如：
   `https://<你的用户名>.github.io/ai-translator-privacy/`
5. 把该 URL 填到 Microsoft Store 合作伙伴中心的「隐私政策 URL」字段。

## 发布前必做
- 打开 `index.html`，把第 69–70 行的 `[您的联系邮箱或网站]` / `[your contact email or website]` 替换成你的真实联系方式，否则商店审核会被打回。
- 如生效日期有变，更新第 31 行的日期。

## 注意
- 本目录只放隐私政策页面，不要把整个项目源码推上来（避免泄露代码）。
- `.nojekyll` 用于禁用 Jekyll 处理，确保页面原样渲染（保留即可）。
