class TrongridProxy < Formula
  desc "Any TronGrid request, with API key rotation"
  homepage "https://github.com/sxwebdev/trongrid-proxy"
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/trongrid-proxy-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9570267e5e8fcae54054b55bf420545736ba3b2d92eb4a732a1a263bdfa8dde5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4df1d4b0a7d1d403cb176b9b582b80fbdd4d0d2aaa803726a27638af848510d5"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.0/trongrid-proxy_0.1.0_darwin_arm64.tar.gz"
      sha256 "31386bf8753761ab67dfca286ad4bd6f83f01359bf44dbfab0b04d2752891bbc"
    end
    on_intel do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.0/trongrid-proxy_0.1.0_darwin_amd64.tar.gz"
      sha256 "08f2023b108137ee8ab0406892f151ff23f102485bf4623054edf7fa719077d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.0/trongrid-proxy_0.1.0_linux_arm64.tar.gz"
      sha256 "baa1f49d81711878dde3c4f08831c7c9414d3985ccad1a91f12280fb2a8ab777"
    end
    on_intel do
      url "https://github.com/sxwebdev/trongrid-proxy/releases/download/v0.1.0/trongrid-proxy_0.1.0_linux_amd64.tar.gz"
      sha256 "64b32472e2c773073f6d40b5aa9cf8586f38622b221ac6eb22fbc5bd94ce03b9"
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
