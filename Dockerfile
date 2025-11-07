# Node.js 20 をベースイメージにする
FROM node:20

# 作業ディレクトリ
WORKDIR /app

# パッケージをコピーしてインストール
COPY package*.json ./
RUN npm ci

EXPOSE 4321

# コンテナを立ち上げ時に bash を起動
CMD ["bash"]
