# TenkaCloud の Homebrew formula。
#
# インストール:
#   brew install susumutomita/tap/tenkacloud
#
# リリース済みの実行ファイルを入れる。cask にすると quarantine が付き、Apple の署名がない
# 実行ファイルを macOS が止めるため、formula にしている。
# url の版と sha256 は scripts/update-tenkacloud が書き換える。手で編集しない。
class Tenkacloud < Formula
  desc "Hands-on cloud competitions, hosted on your own computer"
  homepage "https://tenkacloud.com/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.1.0/tenkacloud-v3.1.0-macos-arm64.tar.gz"
      sha256 "735db25b4aa04a963986b441c2bdb8d01d1b324d04f3ccaa7705fece015b3fc9"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.1.0/tenkacloud-v3.1.0-macos-x64.tar.gz"
      sha256 "dea208f337edcbca04ee76a53ae1456d954d098ff5454ca2937009b56ce6044f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.1.0/tenkacloud-v3.1.0-linux-arm64.tar.gz"
      sha256 "adc2240fc8e81fff808d93e37b21460cc2251899fea05422fff2b6dadc4af7a9"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.1.0/tenkacloud-v3.1.0-linux-x64.tar.gz"
      sha256 "a4b12e7ccb336884b57ceab0946e8ddd2a45944838f57b93ad57f1db109da1aa"
    end
  end

  def install
    bin.install "tenkacloud"
    doc.install Dir["*-NOTICES.*"]
  end

  test do
    assert_match "tenkacloud v#{version},", shell_output("#{bin}/tenkacloud --version")

    admin = free_port
    participant = free_port
    host = spawn bin/"tenkacloud", "start", "--data", testpath/"data",
                 "--admin-port", admin.to_s, "--participant-port", participant.to_s
    begin
      check = "curl --silent --fail --retry 30 --retry-delay 1 --retry-connrefused"
      assert_match '"role":"admin"', shell_output("#{check} http://127.0.0.1:#{admin}/healthz")
      assert_match '"role":"participant"', shell_output("#{check} http://127.0.0.1:#{participant}/healthz")
    ensure
      Process.kill "TERM", host
      Process.wait host
    end
  end
end
