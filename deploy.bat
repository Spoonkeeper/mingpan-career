@echo off
chcp 65001 >nul
echo ============================================================
echo   命盘职业顾问 · GitHub Pages 一键部署
echo ============================================================
echo.

REM ==================== 修改这里 ====================
set "GH_USER=Spoonkeeper"        REM 你的 GitHub 用户名
set "GH_REPO=mingpan-career"     REM 仓库名（可保持默认）
REM ==================================================
set "GH_URL=https://github.com/%GH_USER%/%GH_REPO%.git"
set "GH_PAGES=https://%GH_USER%.github.io/%GH_REPO%/"

cd /d "%~dp0"

REM ---- 0. 检查 git ----
where git >nul 2>nul || (echo [错误] 未检测到 git，请先安装 https://git-scm.com/ & pause & exit /b 1)

REM ---- 1. 初始化仓库 ----
if not exist .git (
    echo [1/5] 初始化 git 仓库...
    git init -b main
) else (
    echo [1/5] git 仓库已存在
)

REM ---- 2. 配置提交者（如未设置）----
git config user.name  >nul 2>nul || git config user.name "%GH_USER%"
git config user.email >nul 2>nul || git config user.email "your@email.com"

REM ---- 3. 提交 ----
echo [2/5] 添加文件并提交...
git add -A
git commit -m "作品集：命盘职业顾问 Career Command Center" 2>&1 || echo        （无新改动，跳过）

REM ---- 4. 关联远程仓库 ----
echo [3/5] 关联远程仓库...
git remote remove origin 2>nul
git remote add origin %GH_URL%

REM ---- 5. 推送 ----
echo [4/5] 推送到 GitHub...
echo        若弹出登录窗口，请用 GitHub 账号登录（或输入 Personal Access Token）
git push -u origin main
if errorlevel 1 (
    echo.
    echo [提示] 推送失败，可能原因：
    echo   1. 仓库 %GH_USER%/%GH_REPO% 尚未创建 - 请先到
    echo      https://github.com/new 创建同名空仓库（不要勾选 README）
    echo   2. 登录信息有误 - 可在推送弹窗中重新登录
    echo   3. 若提示权限，请改用 Personal Access Token：
    echo      GitHub → Settings → Developer settings → Tokens (classic)
    echo      → Generate new token → 勾选 repo → 复制后在弹窗密码处粘贴
    pause
    exit /b 1
)

echo.
echo [5/5] 部署成功！最后一步：启用 GitHub Pages
echo ------------------------------------------------------------
echo   1. 打开 https://github.com/%GH_USER%/%GH_REPO%/settings/pages
echo   2. Source 选择: Deploy from a branch
echo   3. Branch 选择: main  /  root
echo   4. 点 Save，等待 1-2 分钟
echo   5. 访问: %GH_PAGES%
echo ------------------------------------------------------------
echo 简历链接建议写法:
echo   作品集: %GH_PAGES%
echo   代码库: %GH_URL%
pause
