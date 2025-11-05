#!/bin/bash
#frontend/shellscripts

# package.jsonがなければReactプロジェクト作成
if [ ! -f "package.json" ]; then
    echo "Reactプロジェクトを作成中..."
    # -y で自動的にyesと答える
    yes | npx create-react-app . --template typescript
    echo "Reactプロジェクト作成完了！"
fi

exec "$@"