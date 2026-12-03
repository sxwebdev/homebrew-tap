class Xmigrator < Formula
  desc "Transactional SQL migrations for PostgreSQL and SQLite"
  homepage "https://github.com/sxwebdev/xmigrator"
  url "https://github.com/sxwebdev/xmigrator/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2f6ad6310d68aa8200d60b4baaa3860b207744260d2bf9b58ec1bb34cce43194"
  license "MIT"
  head "https://github.com/sxwebdev/xmigrator.git", branch: "master"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/xmigrator-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c1b3348f3c772c09b933d4865c3aee48d51a0230173bd8721306b57e49922969"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0bacd06f55f9507b99d024c1efc9e43b8d15e243c1bf8d1f2e60d8e6e3270b35"
  end

  depends_on "go" => :build

  def install
    # The CLI is its own module. Its go.sum cannot list the xmigrator modules of
    # the same release, because they are tagged together with it, so -mod=mod
    # lets Go add them and verify them through the checksum database.
    ENV["CGO_ENABLED"] = "0"
    ENV["GOWORK"] = "off"
    cd "cmd/xmigrator" do
      system "go", "build", "-mod=mod", *std_go_args(ldflags: "-s -w -X main.version=v#{version}")
    end
  end

  test do
    assert_match "xmigrator version v#{version}", shell_output("#{bin}/xmigrator --version")

    # Applies a real migration with the bundled pure-Go SQLite engine.
    (testpath/"migrations/1_create_users.up.sql").write "CREATE TABLE users(id INTEGER PRIMARY KEY);\n"
    (testpath/"migrations/1_create_users.down.sql").write "DROP TABLE users;\n"
    args = ["--driver", "sqlite", "--dsn", "file:#{testpath}/test.db", "--path", "#{testpath}/migrations"]
    system bin/"xmigrator", "up", *args
    assert_match '"State":"applied"', shell_output("#{bin}/xmigrator status #{args.join(" ")}")
  end
end
