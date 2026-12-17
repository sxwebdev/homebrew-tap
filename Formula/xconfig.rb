class Xconfig < Formula
  desc "Manage encrypted local configuration profiles"
  homepage "https://github.com/sxwebdev/xconfig"
  license "MIT"

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.1/xconfig_0.7.1_darwin_arm64.tar.gz"
      sha256 "81bd27e89bee9f10f9b720c695a5f0429175143fbeaad5597694d3b9961d3d46"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.1/xconfig_0.7.1_darwin_amd64.tar.gz"
      sha256 "ca645f0faa006e333388141116a9b5c1e9cbb43686e47a33e4a6690cccba6dae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.1/xconfig_0.7.1_linux_arm64.tar.gz"
      sha256 "053c5eecc0f64761fcd2f6734d42022e81633c5830a4fa431ec2421e28b48023"
    end
    on_intel do
      url "https://github.com/sxwebdev/xconfig/releases/download/v0.7.1/xconfig_0.7.1_linux_amd64.tar.gz"
      sha256 "2ea002ef2d87ab4fa89c4d72f44388c07d49676a3884c5640c1d9ca2d1536d6d"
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
