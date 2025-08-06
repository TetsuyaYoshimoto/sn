## mid 
docker run --platform linux/amd64 --env-file mid.env -d --name mid-server-container mid-server:latest

## app
docker run -d -p 2222:22 -p 8080:80 -p 2121:21 -p 2323:23 -p 3306:3306 --name vulnerable-target vulnerable-target

## 両方のコンテナを起動
docker-compose up -d

# ログを確認
docker-compose logs -f

# 停止
docker-compose down

# 停止してボリュームも削除
docker-compose down -v