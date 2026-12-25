class EvmProxy < Formula
  desc "JSON-RPC to EVM chains through your own endpoints, with failover"
  homepage "https://github.com/sxwebdev/evm-proxy"
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/evm-proxy-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cb51fee9c6328ef8a0fa1bca3410dfbd3b6470ad7cae552a8254d77caf30950d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c4d1f1f9a575b9a8db506dc3cb21067ce4b3752992de991768454fcf580ad6c3"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.1/evm-proxy_0.1.1_darwin_arm64.tar.gz"
      sha256 "2f65c96db7adb4a1a8ed34cff0330fa49e8abda2d8dbc0e75976365b2fee5a73"
    end
    on_intel do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.1/evm-proxy_0.1.1_darwin_amd64.tar.gz"
      sha256 "039d0a1cbb8b2c5a070038b2391315599cc24364f6cba9b6d83336603aaddaac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.1/evm-proxy_0.1.1_linux_arm64.tar.gz"
      sha256 "f2d9668ac539b273ab3936560bd39c43efcd53bc087bf5afce2cccd9f231da5f"
    end
    on_intel do
      url "https://github.com/sxwebdev/evm-proxy/releases/download/v0.1.1/evm-proxy_0.1.1_linux_amd64.tar.gz"
      sha256 "830a26acbbe188310c42bb85037f88d1b4a834fecac57d1e4834c37b2b8e18e8"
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
