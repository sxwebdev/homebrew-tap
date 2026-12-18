class XconfigKeychain < Formula
  desc "Keychain and trusted session helper for xconfig"
  homepage "https://github.com/sxwebdev/xconfig"
  url on_arch_conditional(
    arm:   "https://github.com/sxwebdev/xconfig/releases/download/cmd/xconfig-keychain/v1.0.0/xconfig-keychain_1.0.0_darwin_arm64.tar.gz",
    intel: "https://github.com/sxwebdev/xconfig/releases/download/cmd/xconfig-keychain/v1.0.0/xconfig-keychain_1.0.0_darwin_amd64.tar.gz",
  )
  version "1.0.0"
  sha256 on_arch_conditional(
    arm:   "70dcecbf17fb30c1e37a73c346641c2feb65fce21daf0441d0668d9a23681d0c",
    intel: "34fb6fb20641e5bdfcda9674358de62a2a066d7531118b5a87d7d0786188e1ca",
  )
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/xconfig-keychain-1.0.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "38960b8d262c867ed7e3dfaaa15234714c6cdb048ada323f16da3d27e7e77536"
  end

  depends_on :macos

  def install
    libexec.install "xconfig-keychain", "xconfig-keychain.json"
  end

  test do
    assert_equal "xconfig-keychain version v#{version}", shell_output("#{libexec}/xconfig-keychain --version").strip
  end
end
