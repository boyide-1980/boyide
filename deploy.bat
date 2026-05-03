@echo off
chcp 65001 > nul
echo ========================================
echo   NanoBananaPro 上传到 GitHub
echo ========================================
echo.

cd /d "%~dp0"

echo [1/8] 检查是否已初始化Git...
if exist .git (
    echo   ✅ 仓库已存在
) else (
    echo   🔄 初始化Git仓库...
    git init
)

echo [2/8] 检查远程仓库是否已设置...
git remote get-url origin >nul 2>&1
if %errorlevel% equ 0 (
    echo   🔄 更新远程仓库地址...
    git remote set-url origin https://github.com/boyide-1980/boyide.git
) else (
    echo   📎 添加远程仓库...
    git remote add origin https://github.com/boyide-1980/boyide.git
)

echo [3/8] 添加所有文件...
git add .

echo [4/8] 配置Git用户信息...
git config user.name "boyide-1980"
git config user.email "your-email@example.com"

echo [5/8] 提交文件...
git commit -m "feat: 更新 - 添加主题切换、风格预设、批量生成功能" 2>nul
if %errorlevel% neq 0 (
    echo   ⚠️  没有新文件需要提交，直接推送现有内容...
)

echo [6/8] 检查分支并重命名...
git branch -M master

echo [7/8] 拉取远程最新代码（避免冲突）...
git pull origin master --allow-unrelated-histories --no-edit 2>nul

echo [8/8] 推送到GitHub...
git push -u origin master --force

echo.
echo ========================================
echo   上传完成！
echo ========================================
pause
