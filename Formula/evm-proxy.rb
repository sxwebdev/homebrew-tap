class EvmProxy < Formula
  desc "JSON-RPC to EVM chains through your own endpoints, with failover"
  homepage "https://github.com/sxwebdev/evm-proxy"
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/evm-proxy-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d69f92609a36110de0e328e717319d09be30659e3690df7231c28608a7f906b9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4fd015da8d7cc0ad25925e06723023073bd63ab416728fef8b80c9411e821df2"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.0/evm-proxy_0.1.0_darwin_arm64.tar.gz"
      sha256 "d550fcbce4e8e02d601f212e9c4b4377a3c0fefabf20aaccc41f6714102b45c5"
    end
    on_intel do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.0/evm-proxy_0.1.0_darwin_amd64.tar.gz"
      sha256 "8ff66d83ef24bf1b2015a89c82f4593792f4a1ac0eea5e5317030c73ce061cde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.0/evm-proxy_0.1.0_linux_arm64.tar.gz"
      sha256 "ac9171803ca4549246cda41613e35bb47dd195a89d9f798a520d7187d1b3b3ac"
    end
    on_intel do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.0/evm-proxy_0.1.0_linux_amd64.tar.gz"
      sha256 "339d028091bfa0ef758b272e9dd49527e0ce8d8c529b7b6e3d7034a1c9f21a02"
    end
  end

  def install
    bin.install "evm-proxy"
  end

  test do
    assert_match "evm-proxy version v#{version}", shell_output("#{bin}/evm-proxy --version")

    # Without endpoints it stops before the network, with its own error.
    (testpath/"config.yaml").write ""
    output = shell_output("#{bin}/evm-proxy --config #{testpath}/config.yaml rpc eth eth_blockNumber 2>&1", 3)
    assert_match "no_endpoints", output
  end
end
