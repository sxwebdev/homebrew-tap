class Skills < Formula
  desc "Manage AI agent skills from Git repositories and local paths"
  homepage "https://github.com/sxwebdev/skills"
  license "MIT"

  bottle do
    root_url "https://github.com/sxwebdev/homebrew-tap/releases/download/skills-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "f800121e7ca53449aa357e8c78415ceb9621e3f13b5d03c2c4f8121424d87395"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1820154150b173ce0852e5b5afd73a5b40ca0c855c9d20e732ed63d5c93741b7"
  end

  # Pre-built binaries of the GitHub release: installing needs no Go.
  on_macos do
    on_arm do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.0/skills_0.1.0_darwin_arm64.tar.gz"
      sha256 "12730d4e4d7d9b0b70b174d092c5b285d3002f7eb8d66d310874011b4979b30d"
    end
    on_intel do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.0/skills_0.1.0_darwin_amd64.tar.gz"
      sha256 "5ddb4ba50a5517122f8be23d93a432cd11b2cc14749aae7a93cb0e7e5014316d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.0/skills_0.1.0_linux_arm64.tar.gz"
      sha256 "bff5f610c68409aaf73868b159527dee33a00e7a49ab0c7f9e5e30f2c7844129"
    end
    on_intel do
      url "https://github.com/sxwebdev/skills/releases/download/v0.1.0/skills_0.1.0_linux_amd64.tar.gz"
      sha256 "1a9218fa5f46ce7895ab51c7b80702d60a46c44babbaad7a461b09860eb4f154"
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
