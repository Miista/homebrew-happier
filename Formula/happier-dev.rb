class HappierDev < Formula
  desc "Mobile and Web client for Claude Code and Codex (dev channel)"
  homepage "https://github.com/happier-dev/happier"
  version "0.2.28-dev.24"

  conflicts_with "happier",
    because: "both install the `happier` binary"
  conflicts_with "happier-next",
    because: "both install the `happier` binary"

  on_macos do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-arm64.tar.gz"
      sha256 "cdcb2d650373026408d9057913809bab23a9e9d6cf3ab423411ce98526a96b87"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-x64.tar.gz"
      sha256 "3d750fa767ddf2d4cd70d4f7a51fa040ad531561a4a6301af8aa29ccf532227a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-arm64.tar.gz"
      sha256 "3c203467b36cdd16a6d0598d9b2607a18c068fc1a5f80094614f57a1ab05999f"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-x64.tar.gz"
      sha256 "ffc91560734909c04e881dcb523f0dc212bd4132c57f2fdfab01ae378161b6ff"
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
