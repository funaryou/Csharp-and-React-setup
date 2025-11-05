# backend/Dockerfile
FROM mcr.microsoft.com/dotnet/sdk:8.0

WORKDIR /workspace/Api

RUN apt-get update && apt-get install -y \
    git \
    vim \
    curl \
    && rm -rf /var/lib/apt/lists/*

RUN dotnet tool install -g dotnet-script
ENV PATH="${PATH}:/root/.dotnet/tools"

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
# Web APIを自動起動する場合
# CMD ["dotnet", "watch", "run"]
# 手動起動したい場合
CMD ["dotnet", "watch", "run", "--urls", "http://0.0.0.0:5000"]
