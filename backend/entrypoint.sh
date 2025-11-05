#!/bin/bash
# backend/entrypoint.sh


# プロジェクトがなければ作成
if [ ! -f "Api.csproj" ]; then
    echo "プロジェクトを作成中..."
    dotnet new webapi
    echo "プロジェクト作成完了！"
fi

# コンテナを起動し続ける
exec "$@"
