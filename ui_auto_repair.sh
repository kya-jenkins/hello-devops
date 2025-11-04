#!/bin/bash
# VS Code UI 완전 복구 스크립트 (for Ubuntu 22.04)

echo "🧹 VS Code UI 캐시 및 설정 초기화 중..."

# VS Code 완전 종료
pkill -f code

# 캐시 및 임시 데이터 정리
rm -rf ~/.config/Code/Cache
rm -rf ~/.config/Code/CachedData
rm -rf ~/.config/Code/CachedConfiguration
rm -rf ~/.config/Code/Service Worker
rm -rf ~/.config/Code/User/workspaceStorage
rm -rf ~/.vscode/extensions/github.vscode-pull-request-github*
rm -rf ~/.cache/*

# GitHub 확장 재설치
echo "🔄 GitHub 확장 재설치..."
code --install-extension GitHub.vscode-pull-request-github

# 기본 테마와 UI 설정 복원
echo "🛠️ 기본 설정 복원..."
mkdir -p ~/.config/Code/User
cat > ~/.config/Code/User/settings.json << 'EOF'
{
    "workbench.colorTheme": "Default Light+",
    "workbench.iconTheme": "vs-seti",
    "workbench.startupEditor": "welcomePage",
    "window.restoreWindows": "one",
    "workbench.activityBar.visible": true,
    "workbench.sideBar.location": "left",
    "explorer.openEditors.visible": 5
}
EOF

# VS Code 재시작
echo "🚀 VS Code 다시 시작!"
nohup code . >/dev/null 2>&1 &
sleep 3
echo "✅ VS Code UI 복구 완료! 노란 폴더 아이콘과 GitHub 버튼을 확인하세요."
