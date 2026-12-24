class HappierDev < Formula
  desc "Mobile and Web client for Claude Code and Codex (dev channel)"
  homepage "https://github.com/happier-dev/happier"
  version "0.2.28-dev.15"

  conflicts_with "happier",
    because: "both install the `happier` binary"
  conflicts_with "happier-next",
    because: "both install the `happier` binary"

  on_macos do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-arm64.tar.gz"
      sha256 "57ef98943a39b71dcd69b5dd1b65e918b80c6bc0beda43d150874d8531e05bcb"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-x64.tar.gz"
      sha256 "94f3f5efe57a6de9db865db647785f284eaceae649ad427d186f95b46aa3814d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-arm64.tar.gz"
      sha256 "b3b9c386ed636ec357a951df540e160f48116fa26fa177b1af92b70e19def159"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-x64.tar.gz"
      sha256 "7d1826ced3f694d63f4ce2c4ddde3267e75bace08af5b88f8c82032b3c0e97cf"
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
