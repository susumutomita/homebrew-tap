# Koto の Homebrew cask。
#
# インストール:
#   brew install --cask susumutomita/tap/koto
#
# version と sha256 は .github/workflows/sync-cask.yml が
# susumutomita/koto-input の最新リリースに合わせて自動更新する
# （6 時間ごと + workflow_dispatch）。手動編集は不要。
cask "koto" do
  version "1.0.1"
  sha256 "0edf980fdd865b3c02a3255da1d15e53e57ab196ff02a2864b503c2868c6c4ea"

  url "https://github.com/susumutomita/koto-input/releases/download/v#{version}/Koto-v#{version}.zip"
  name "Koto"
  desc "On-device AI Japanese input method powered by Apple Intelligence"
  homepage "https://github.com/susumutomita/koto-input"

  artifact "Koto.app", target: "~/Library/Input Methods/Koto.app"

  caveats <<~EOS
    インストール後の手順:
      1. 一度ログアウトして再ログインする（入力メソッドの再走査のため）
      2. システム設定 > キーボード > 入力ソース > 編集 > + ボタン
      3. 「日本語」から Koto を追加する

    署名・公証されていないリリースは Gatekeeper にブロックされる。その場合:
      xattr -dr com.apple.quarantine "$HOME/Library/Input Methods/Koto.app"
    を実行するか、ソースから `make ime-install` でビルドする。

    必要環境: macOS 26 以降 / Apple Silicon / Apple Intelligence 有効
  EOS
end
