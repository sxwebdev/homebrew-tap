class Xconfig < Formula
  desc "Manage encrypted local configuration profiles"
  homepage "https://github.com/sxwebdev/xconfig"
  version "0.7.0"
  license "MIT"
  revision 1

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.0/xconfig_0.7.0_darwin_arm64.tar.gz"
      sha256 "e451e7b4aa3e4d5703db48a7ecdc27d618c672cf3077b9b46e06f1556cf45a2d"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.0/xconfig_0.7.0_darwin_amd64.tar.gz"
      sha256 "641e06ad4d159bd86559a3073a9808eabc380d3350a293a053b6363f80e9f0e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.0/xconfig_0.7.0_linux_arm64.tar.gz"
      sha256 "d8cbab76377e38a5a7c24284daf36a8f5b1c6b15413916640d5f0b710527936f"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.0/xconfig_0.7.0_linux_amd64.tar.gz"
      sha256 "f8c683987176f7348c9afc32afa3a915bbc85a66a054817726ab93d646015923"
    end
  end

  def install
    bin.install "xconfig"
  end

  test do
    assert_match "xconfig version v#{version}", shell_output("#{bin}/xconfig --version")

    (testpath/"sample.env").write "TOKEN=fake-test-value\n"
    output = shell_output("#{bin}/xconfig import --app demo --from sample.env --dry-run")
    assert_match "TOKEN", output
    refute_match "fake-test-value", output
  end
end
