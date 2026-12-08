class Xmigrator < Formula
  desc "Transactional SQL migrations for PostgreSQL and SQLite"
  homepage "https://github.com/sxwebdev/xmigrator"
  license "MIT"
  revision 1

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/xmigrator-0.1.1_1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4bdf0a925794ff670d839f31c373c4a6d7d5ee06d2a82a945621754dca8ee7d6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "279498baa7b10f3cd803db288ba466b5d9d21ffcdb70e66b7bea952a5f1d9c33"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.1/xmigrator_0.1.1_darwin_arm64.tar.gz"
      sha256 "f465c01e12c5e0c0d3775478013c9bdb8816e708283ddce5be546c51b4905e87"
    end
    on_intel do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.1/xmigrator_0.1.1_darwin_amd64.tar.gz"
      sha256 "b7a21ede59c0fe83bbef11c35b9e3a4afd0cc3ccdc2b3ef82f0f599c91ff1a2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.1/xmigrator_0.1.1_linux_arm64.tar.gz"
      sha256 "4b3df6b8dd83054f07f7de76f7f19ce9cc9e2e8163f114975aa556ece7c0af37"
    end
    on_intel do
      url "https://github.com/sxwebdev/xmigrator/releases/download/v0.1.1/xmigrator_0.1.1_linux_amd64.tar.gz"
      sha256 "fbbc51dc9edd09d5bf5463f8c020d069eca24df1d88f5c8bfc6c650f9cebdde1"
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
