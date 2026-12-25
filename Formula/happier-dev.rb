class HappierDev < Formula
  desc "Mobile and Web client for Claude Code and Codex (dev channel)"
  homepage "https://github.com/happier-dev/happier"
  version "0.2.28-dev.18"

  conflicts_with "happier",
    because: "both install the `happier` binary"
  conflicts_with "happier-next",
    because: "both install the `happier` binary"

  on_macos do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-arm64.tar.gz"
      sha256 "90f9fca5e7312936ee53c72aa2cef1986d744b8ec8b7b71d2c06c66d9a1f9f91"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-x64.tar.gz"
      sha256 "e31438c395219c101e59845febec2069567e126c5ad485d5ff392e9eba434d78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-arm64.tar.gz"
      sha256 "9e266d405a25f8d56d9a1cdb514c3a762a486974fecb31dabd063cb78064c260"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-x64.tar.gz"
      sha256 "cf3479544b10a580978d19341496d1d5878e31bd1ee8f6c2c47471250031cd2a"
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
