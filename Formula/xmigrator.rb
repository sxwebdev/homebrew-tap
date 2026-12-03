class Xmigrator < Formula
  desc "Transactional SQL migrations for PostgreSQL and SQLite"
  homepage "https://github.com/sxwebdev/xmigrator"
  url "https://github.com/sxwebdev/xmigrator/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "860b823549f92e9ed295834b63f74a018428773c279335bf8db3a3b5a76c8ac8"
  license "MIT"
  head "https://github.com/sxwebdev/xmigrator.git", branch: "master"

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
