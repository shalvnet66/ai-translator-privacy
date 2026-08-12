@echo off
rem ===========================================================================
rem AI Local Translator 隐私政策 -> 推送到已建好的 GitHub 仓库
rem 前置：本机装了 git；且已手动在 github.com 建好空仓库
rem        https://github.com/shalvnet66/ai-translator-privacy
rem 首次 push 时 git 会弹窗/设备码让你用 GitHub 账号授权（Edge 已登录可直接过）。
rem ===========================================================================
setlocal
cd /d "%~dp0"

git init -q
git add index.html .nojekyll
git commit -q -m "Add privacy policy for AI Local Translator"

git branch -M main
git remote get-url origin >nul 2>&1
if errorlevel 1 (
  git remote add origin https://github.com/shalvnet66/ai-translator-privacy.git
) else (
  git remote set-url origin https://github.com/shalvnet66/ai-translator-privacy.git
)

echo.
echo 正在推送到 https://github.com/shalvnet66/ai-translator-privacy ...
echo （若弹出 GitHub 登录，请用你的账号授权）
git push -u origin main
if errorlevel 1 (
  echo.
  echo [!] 推送失败。常见原因：未登录 GitHub / 仓库名不符 / 网络问题。
  echo     可改用 Personal Access Token：推送时用户名填 shalvnet66，密码填 token。
  goto :end
)
echo.
echo [OK] 推送成功。
echo 下一步（网页手动，CLI 无法自动完成）：
echo   打开 https://github.com/shalvnet66/ai-translator-privacy/settings/pages
echo   Source 选 "Deploy from a branch" -> Branch 选 main -> 目录 /(root) -> Save
echo   约 1 分钟后生效，隐私政策地址为：
echo   https://shalvnet66.github.io/ai-translator-privacy/
:end
pause
