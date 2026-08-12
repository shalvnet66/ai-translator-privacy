@echo off
rem ===========================================================================
rem AI Local Translator 隐私政策 -> GitHub Pages 一键发布脚本
rem 前置条件（在你本机 Windows 上）：
rem   1) 已安装 git  (https://git-scm.com)
rem   2) 已安装 GitHub CLI  (https://cli.github.com) 且已登录：gh auth login
rem   3) 双击本文件即可；或在本目录打开终端执行 deploy.bat
rem ===========================================================================
setlocal
set REPO=ai-translator-privacy
cd /d "%~dp0"

echo [1/4] 初始化本地 git 仓库（仅含隐私政策两文件）...
git init -q
git add index.html .nojekyll
git commit -q -m "Add privacy policy for AI Local Translator"

echo [2/4] 用 gh 创建公开仓库 %REPO% 并推送...
gh repo create %REPO% --public --source=. --remote=origin --push -d "Privacy policy for AI Local Translator"
if errorlevel 1 (
  echo.
  echo [!] gh 创建/推送失败。请确认：gh 已登录(gh auth status)、仓库名未被占用。
  echo     也可改为手动：先在 github.com 网页建空仓库 %REPO%，再执行：
  echo       git remote add origin https://github.com/%%USERNAME%%/%REPO%.git
  echo       git branch -M main
  echo       git push -u origin main
  goto :end
)

echo [3/4] 推送完成。
for /f "tokens=*" %%u in ('gh api user --jq .login') do set USER=%%u
echo.
echo 你的隐私政策地址将是：
echo   https://%USER%.github.io/%REPO%/
echo.
echo [4/4] 最后一步（网页操作，无法用 CLI 自动完成）：
echo   打开 https://github.com/%USER%/%REPO%/settings/pages
echo   Source 选 "Deploy from a branch" -> Branch 选 main -> 目录 /(root) -> Save
echo   约 1 分钟后页面生效，把上面 URL 填到 Microsoft Store 合作伙伴中心。
:end
pause
