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
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.2.0/tenkacloud-v3.2.0-macos-arm64.tar.gz"
      sha256 "0f66b3649684099af68c76e6abf30438567eabd39786a3786637ed48b0fbcbcb"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.2.0/tenkacloud-v3.2.0-macos-x64.tar.gz"
      sha256 "f79dd1192ec61dbe98b7696878aa5237bc0ced271c197bcdf198e5b3add41bb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.2.0/tenkacloud-v3.2.0-linux-arm64.tar.gz"
      sha256 "5c2d336e469234c07ec15d94c05121ebeecee8dfdcbb7c4dbef9a526318097e6"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.2.0/tenkacloud-v3.2.0-linux-x64.tar.gz"
      sha256 "d974734888d7251e66655039ec36368de92197b9a5e070a232436780edc8aeb2"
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
