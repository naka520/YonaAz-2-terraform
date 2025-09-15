## Terraform で Azure 構築【入門編】サンプルリポジトリ

YonaYona Azure ゆるっと IaC 会 #初心者歓迎のイベントで紹介したストレージアカウントを構築するための Terraform のサンプルリポジトリです。

### 実行方法

#### 前提条件

- Azure CLI がインストールされていること
- Azure CLI でログイン済みであること
- Terraform がインストールされていること

#### コード内の設定

1. fork 後、クローンします
2. providers.tf 内の `subscription_id` を自分のサブスクリプション ID に変更します（入力したサブスクリプション ID を GitHub にコミットしないように注意）
3. `terraform init` を実行してプロバイダーを初期化します
4. `terraform plan` を実行して、リソースの作成内容を確認します
   - ここで、画像パスは`./pipi.png`を入力します
5. `terraform apply` を実行して、リソースを作成します
   - ここで、画像パスは`./pipi.png`を入力します
6. `terraform destroy` を実行して、作成したリソースを削除します
   - ここで、画像パスは`./pipi.png`を入力します
