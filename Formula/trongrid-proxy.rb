class TrongridProxy < Formula
  desc "Any TronGrid request, with API key rotation"
  homepage "https://github.com/sxwebdev/trongrid-proxy"
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/trongrid-proxy-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1c8286873b51bc1c021611ee6fb6ed6ce50672ac8008018ef71c163adc7ec7f6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "fa3dee197ec7af25c94c1913b7438bc4fb71622b8313ffb47aa3c5bee92d5e7f"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.1/trongrid-proxy_0.1.1_darwin_arm64.tar.gz"
      sha256 "24711630bdb5adc58cb3d95d981dc36ffb47e7adeb01152e80b476ebdac0f7bc"
    end
    on_intel do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.1/trongrid-proxy_0.1.1_darwin_amd64.tar.gz"
      sha256 "b5f5df154ac66689b8d384939c653aaa2be9f75edc9534c7101e2ac605fca8ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.1/trongrid-proxy_0.1.1_linux_arm64.tar.gz"
      sha256 "705e7fd0f562954a88c1573575de6a124e687f1ed6b9518bbafe13fca3042a48"
    end
    on_intel do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.1/trongrid-proxy_0.1.1_linux_amd64.tar.gz"
      sha256 "7681a67ffa4577efb1c6dac591128a70dce552e35e4c1dac015f61d998bb998c"
    end
  end

  def install
    bin.install "trongrid-proxy"
  end

  test do
    assert_match "trongrid-proxy version v#{version}", shell_output("#{bin}/trongrid-proxy --version")

    # Without keys it stops before the network, with its own error.
    (testpath/"config.yaml").write ""
    output = shell_output("#{bin}/trongrid-proxy --config #{testpath}/config.yaml get /wallet/getnowblock 2>&1", 3)
    assert_match "no_keys", output
  end
end
