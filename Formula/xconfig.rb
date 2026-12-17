class Xconfig < Formula
  desc "Manage encrypted local configuration profiles"
  homepage "https://github.com/sxwebdev/xconfig"
  url "https://github.com/sxwebdev/xconfig/archive/62fad153c2930e1303eb75760eb03b452ae6afeb.tar.gz"
  version "0.7.0"
  sha256 "f39ac3813182e710308ac46f89f5caf63623219c1a5a6df54d68feb13f3fc085"
  license "MIT"

  depends_on "go" => :build

  def install
    # Resolve the CLI and its companion modules from this same source archive.
    system "go", "run", "tools/dev.go", "workspace"
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=v#{version}"), "./cmd/xconfig"
  end

  test do
    assert_match "xconfig version v#{version}", shell_output("#{bin}/xconfig --version")

    (testpath/"sample.env").write "TOKEN=fake-test-value\n"
    output = shell_output("#{bin}/xconfig import --app demo --from sample.env --dry-run")
    assert_match "TOKEN", output
    refute_match "fake-test-value", output
  end
end
