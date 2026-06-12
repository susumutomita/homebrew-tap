# homebrew-tap

susumutomita 製ツールの Homebrew tap。

## 使い方

```bash
brew install --cask susumutomita/tap/koto
```

## 提供パッケージ

| 名前 | 種別 | 説明 |
|------|------|------|
| [koto](https://github.com/susumutomita/koto-input) | cask | オンデバイス AI 日本語入力メソッド |

## 更新の仕組み

cask の `version` と `sha256` は `.github/workflows/sync-cask.yml` が上流リポジトリの最新リリースに合わせて自動更新する（6 時間ごとの cron と手動トリガー）。
