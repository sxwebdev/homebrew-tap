class Xconfig < Formula
  desc "Manage encrypted local configuration profiles"
  homepage "https://github.com/sxwebdev/xconfig"
  license "MIT"

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    depends_on "sxwebdev/tap/xconfig-keychain"

    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.0/xconfig_0.8.0_darwin_arm64.tar.gz"
      sha256 "da36eb974fd0a88c7a0608c79ee2648cb6300b9bd1afb14ab8c5eb6b975b1437"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.0/xconfig_0.8.0_darwin_amd64.tar.gz"
      sha256 "a75cda5ad26951e2fa0fdff642a87fd8e6d37f3cf60d765000b6007486578a25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.0/xconfig_0.8.0_linux_arm64.tar.gz"
      sha256 "e53b0ac643dadf1504c4d93c78f4b876221867ff21e8b35d382933dd8fdb66e7"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.0/xconfig_0.8.0_linux_amd64.tar.gz"
      sha256 "2bc5e4f5e2c01986fbc19d6b63ca5657ed74df1a9787ec6f6dfb60bd6276af93"
    end
  end

  def install
    bin.install "xconfig"
    libexec.install "xconfig.json" if OS.mac?
  end

  test do
    assert_match "xconfig version v#{version}", shell_output("#{bin}/xconfig --version")

    (testpath/"sample.env").write "TOKEN=fake-test-value\n"
    output = shell_output("#{bin}/xconfig import --app demo --from sample.env --dry-run")
    assert_match "TOKEN", output
    refute_match "fake-test-value", output
  end
end
