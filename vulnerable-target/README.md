# ServiceNow Discovery用 脆弱性検知テストサーバー

このコンテナは、ServiceNowのDiscovery機能で脆弱性検知をテストするためのAlpine Linuxベースの軽量サーバーです。

## バージョン

- **標準版**: `Dockerfile` - Apache, MariaDB, FTP含む (~50MB)
- **軽量版**: `Dockerfile.minimal` - SSH, Telnet, HTTP のみ (~10MB)

## 含まれるサービス

- **SSH** (Port 22): リモートアクセス用
- **Apache HTTP** (Port 80): Webサーバー
- **FTP** (Port 21): ファイル転送
- **Telnet** (Port 23): 非暗号化リモートアクセス
- **MySQL** (Port 3306): データベース

## 認証情報

### Discovery用ユーザー
- **ユーザー名**: discovery
- **パスワード**: discovery123
- **権限**: sudo権限あり

### 管理者ユーザー
- **ユーザー名**: root
- **パスワード**: vulnerable123

## 脆弱性

このサーバーには以下の脆弱性が含まれています：

1. **弱いパスワード**: 簡単に推測可能なパスワード
2. **古いソフトウェアバージョン**: 既知の脆弱性を持つ可能性
3. **不要なサービス**: Telnetなどの非暗号化プロトコル
4. **Webアプリケーション脆弱性**: SQLインジェクション、XSS
5. **情報漏洩**: システム情報の過度な露出

## 使用方法

### 標準版（Alpine + 全サービス）
```bash
cd vulnerable-target
docker build -t vulnerable-target .
docker run -d -p 2222:22 -p 8080:80 -p 2121:21 -p 2323:23 -p 3306:3306 --name vulnerable-target vulnerable-target
```

### 軽量版（Alpine + 最小サービス）
```bash
cd vulnerable-target
docker build -f Dockerfile.minimal -t vulnerable-target-minimal .
docker run -d -p 2222:22 -p 8080:80 -p 2323:23 --name vulnerable-target-minimal vulnerable-target-minimal
```

### Docker Composeで起動（推奨）
```bash
cd vulnerable-target
docker-compose up -d
```

### アクセス方法
- **Web**: http://localhost:8080
- **SSH**: ssh discovery@localhost -p 2222
- **FTP**: ftp localhost 2121
- **Telnet**: telnet localhost 2323
- **MySQL**: mysql -h localhost -P 3306 -u discovery -p

## ServiceNow Discovery設定

Discovery設定時に以下の情報を使用してください：

- **IPアドレス**: コンテナのIPアドレス（docker network内）
- **認証情報**: discovery / discovery123
- **ポート**: 標準ポート（22, 80, 21, 23, 3306）

## 注意事項

⚠️ **警告**: このコンテナは意図的に脆弱性を含んでいます。本番環境では使用せず、隔離されたテスト環境でのみ使用してください。