class XconfigKeychain < Formula
  desc "Keychain and trusted session helper for xconfig"
  homepage "https://github.com/sxwebdev/xconfig"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/sxwebdev/xconfig/releases/download/cmd/xconfig-keychain/v1.0.0/xconfig-keychain_1.0.0_darwin_arm64.tar.gz"
    sha256 "70dcecbf17fb30c1e37a73c346641c2feb65fce21daf0441d0668d9a23681d0c"
  end
  on_intel do
    url "https://github.com/sxwebdev/xconfig/releases/download/cmd/xconfig-keychain/v1.0.0/xconfig-keychain_1.0.0_darwin_amd64.tar.gz"
    sha256 "34fb6fb20641e5bdfcda9674358de62a2a066d7531118b5a87d7d0786188e1ca"
  end

  def install
    libexec.install "xconfig-keychain", "xconfig-keychain.json"
  end

  test do
    assert_match version.to_s, shell_output("#{libexec}/xconfig-keychain --version")
  end
end
