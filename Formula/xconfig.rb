class Xconfig < Formula
  desc "Manage encrypted local configuration profiles"
  homepage "https://github.com/sxwebdev/xconfig"
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/xconfig-0.8.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2935072088e2c487925cf74e9dd0bd67f9afe14036d0c6189a11ac86268223aa"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1765b6aca28a7cda33ae63a43b8ab869cc335c18c223ae9938266e779f2b1d35"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    depends_on "sxwebdev/tap/xconfig-keychain"

    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.1/xconfig_0.8.1_darwin_arm64.tar.gz"
      sha256 "09e9c18656e0a3d289fa0dd7d5857b4a9217a634aeeb703f20c76d538c69bc53"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.1/xconfig_0.8.1_darwin_amd64.tar.gz"
      sha256 "d778d8a49cf8ba5fefe3c83bcec9b7dac0ba85965696f2a0d315350a13b584e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.1/xconfig_0.8.1_linux_arm64.tar.gz"
      sha256 "5c5148e04ca86db106887e8bb0703229bd11ceae8067ed5f1496385597b2dbb1"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.8.1/xconfig_0.8.1_linux_amd64.tar.gz"
      sha256 "a11656a69c45ae3d302e374c78f2f96f14983d1a6c7f0c21debeabc61adfb07f"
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
