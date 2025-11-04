#!/bin/bash
echo "🔧 VS Code + GitHub 자동복구 스크립트를 시작합니다..."

# 1️⃣ VS Code 프로세스 종료
pkill -f code 2>/dev/null

# 2️⃣ 캐시 및 설정 초기화
echo "🧹 오래된 설정을 정리합니다..."
rm -rf ~/.config/Code/Cache ~/.config/Code/CachedData
mkdir -p ~/.config/Code/User

# 3️⃣ UI 테마 복원 (노란폴더 아이콘용)
echo '{ "workbench.iconTheme": "vscode-icons" }' > ~/.config/Code/User/settings.json

# 4️⃣ GitHub 관련 확장 설치 및 최신화
echo "📦 GitHub 확장을 설치 중입니다..."
code --install-extension GitHub.vscode-pull-request-github --force
code --install-extension vscode-icons-team.vscode-icons --force

# 5️⃣ VS Code 재시작
echo "🚀 VS Code를 다시 시작합니다..."
code . &

echo "✅ 완료되었습니다!"
echo "👉 이제 VS Code 왼쪽 사이드바에서 'Source Control (Y자 아이콘)'을 클릭하고"
echo "   'Sign in to GitHub' 또는 'Publish to GitHub' 버튼을 클릭하세요."
