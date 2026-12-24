class HappierDev < Formula
  desc "Mobile and Web client for Claude Code and Codex (dev channel)"
  homepage "https://github.com/happier-dev/happier"
  version "0.2.28-dev.14"

  conflicts_with "happier",
    because: "both install the `happier` binary"
  conflicts_with "happier-next",
    because: "both install the `happier` binary"

  on_macos do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-arm64.tar.gz"
      sha256 "e5f64e0306ff58f4dd66d70ac6ce73231204981128d3ce25b204c706888338b7"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-x64.tar.gz"
      sha256 "573db9a28644ad369be4b5f0bcb82603ef504f506e704caf2a043474c8b81721"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-arm64.tar.gz"
      sha256 "f630907a822932a7469b4d2c6ccb1d7f1b4cb95de5ec103ceadf36b2791047ce"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-x64.tar.gz"
      sha256 "11aed6d55096b9339619998827f9b3e77fcfd3c75ab4cd5de666dbe459f20a98"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"happier"
    system "xattr", "-drs", "com.apple.quarantine", prefix if OS.mac?
  end

  def caveats
    <<~EOS
      If Happier is installed as a background service, run this after every upgrade:
        happier service install --yes

      Until you do, new sessions fail to start. Running sessions are kept.
      Do not use `happier service restart` for this: it starts the old version,
      which Homebrew has removed.
    EOS
  end

  test do
    system bin/"happier", "--version"
  end
end
