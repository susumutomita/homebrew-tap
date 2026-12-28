# TenkaCloud の Homebrew formula。
#
# インストール:
#   brew install susumutomita/tap/tenkacloud
#
# リリース済みの実行ファイルを入れる。cask にすると quarantine が付き、Apple の署名がない
# 実行ファイルを macOS が止めるため、formula にしている。
# version と sha256 は scripts/update-tenkacloud が書き換える。手で編集しない。
class Tenkacloud < Formula
  desc "Hands-on cloud competitions, hosted on your own computer"
  homepage "https://tenkacloud.com/"
  version "3.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v#{version}/tenkacloud-v#{version}-macos-arm64.tar.gz"
      sha256 "06b98d4a209bef77d7c5befbac39d52d85684d4e34ec6386b57648665f9de26f"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v#{version}/tenkacloud-v#{version}-macos-x64.tar.gz"
      sha256 "6676add5a580b0671438a0ad3cd23f26e6ee4e8e1b8586d75f96af7c3c51f69e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v#{version}/tenkacloud-v#{version}-linux-arm64.tar.gz"
      sha256 "f8854c88b4914bf9ad8e70274711bbe8d6231f4de92820c04bf5986bdaf8a04b"
    end
    on_intel do
      url "https://github.com/susumutomita/TenkaCloud/releases/download/v#{version}/tenkacloud-v#{version}-linux-x64.tar.gz"
      sha256 "e634cce128aa148ee7a5a4d3ada34a34a1e837a72b85a20afdade71b7ea70a01"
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
