# homebrew-tap

susumutomita 製ツールの Homebrew tap。

## 使い方

```bash
brew install susumutomita/tap/tenkacloud
brew install --cask susumutomita/tap/koto
```

新しい版への更新は `brew upgrade tenkacloud` です。

## 提供パッケージ

| 名前 | 種別 | 説明 |
|------|------|------|
| [tenkacloud](https://github.com/susumutomita/TenkaCloud) | formula | 自分の PC で開けるクラウド競技。入れたら `tenkacloud` で起動する (macOS / Linux) |
| [koto](https://github.com/susumutomita/koto-input) | cask | オンデバイス AI 日本語入力メソッド |

## 更新の仕組み

- **tenkacloud**: `scripts/update-tenkacloud v3.0.0` のように版を渡すと、公開済みのリリースの checksum で `Formula/tenkacloud.rb` を書き換える。変更は `.github/workflows/test-tenkacloud.yml` が macOS と Linux の 4 種類で、入れて起動するところまで確かめる。
- **koto**: cask の `version` と `sha256` は `.github/workflows/sync-cask.yml` が上流リポジトリの最新リリースに合わせて自動更新する（6 時間ごとの cron と手動トリガー）。
