class Xmigrator < Formula
  desc "Transactional SQL migrations for PostgreSQL and SQLite"
  homepage "https://github.com/sxwebdev/xmigrator"
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/xmigrator-0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "47cb9683822c89ba87bfe979cca7be7d155364814c5a2be28f693e445cff2be9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4e6625bc565a319806adf91e28a9e577fbe180cb019dc2ea738cb57b7568811d"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.2/xmigrator_0.1.2_darwin_arm64.tar.gz"
      sha256 "0fab9973de8852b13d4cbd0d19bea3442043c77a2fda61ea4bc6824e746280dc"
    end
    on_intel do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.2/xmigrator_0.1.2_darwin_amd64.tar.gz"
      sha256 "7d8033fae850bcea7ace9497214e1c06cb0c875f510533935c365f520cf30b3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.2/xmigrator_0.1.2_linux_arm64.tar.gz"
      sha256 "7bcbd32cbb344c9f4decbd2a74f814475b977d7c2951b90a406dce6555c6eb54"
    end
    on_intel do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.2/xmigrator_0.1.2_linux_amd64.tar.gz"
      sha256 "01244b71d82d286c4c3cfb2b146885355c5b50088f6683a06d592844975db53e"
    end
  end

  def install
    bin.install "xmigrator"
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
