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
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.3.0/tenkacloud-v3.3.0-macos-arm64.tar.gz"
      sha256 "e9797dae58d32143c6378f3633f919d33261f3e435aef1b9a9fe9088cebc8d6e"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.3.0/tenkacloud-v3.3.0-macos-x64.tar.gz"
      sha256 "b0f9d3353fbea7179b6f8d932e6bd69fe8d664d2696a424bb864fd5ff10fb2a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.3.0/tenkacloud-v3.3.0-linux-arm64.tar.gz"
      sha256 "64120cca563002e886299f2c092a0481f1fbe6de7670ec55e55553b5e1a59a1d"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v3.3.0/tenkacloud-v3.3.0-linux-x64.tar.gz"
      sha256 "cce55b7fc6e65528a991fbea9d22bbffeae4c5ab244d1d74e10b23e3e6c68af9"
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
