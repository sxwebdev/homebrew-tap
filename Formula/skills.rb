class Skills < Formula
  desc "Manage AI agent skills from Git repositories and local paths"
  homepage "https://github.com/sxwebdev/skills"
  license "MIT"

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.1/skills_0.1.1_darwin_arm64.tar.gz"
      sha256 "3ae1cf5de56b205142a15832d08518ce085de9ac5f70155d6a2ad7f2fcb1da33"
    end
    on_intel do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.1/skills_0.1.1_darwin_amd64.tar.gz"
      sha256 "6ba062007194ef2bb28a3ea8a16429ccf7bd9d3686c3b4747c4b833b3793115a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.1/skills_0.1.1_linux_arm64.tar.gz"
      sha256 "de8177bdc9f01aa2e54f635e33494e783020630e7e7dc7088b7a8ee681b80614"
    end
    on_intel do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.1/skills_0.1.1_linux_amd64.tar.gz"
      sha256 "3cf4d886e5e6c6ee9bd906a45a77b7d4692058b1dfe157542d6f8ca85f89ad92"
    end
  end

  def install
    bin.install "skills"
  end

  test do
    assert_match "skills version v#{version}", shell_output("#{bin}/skills --version")

    # Scaffolds a skill without touching the network or the agents.
    system bin/"skills", "init", "demo"
    assert_match "name: demo", (testpath/"skills/demo/SKILL.md").read
  end
end
