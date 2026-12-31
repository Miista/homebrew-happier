class HappierDev < Formula
  desc "Mobile and Web client for Claude Code and Codex (dev channel)"
  homepage "https://github.com/happier-dev/happier"
  version "0.2.29-dev.1"

  conflicts_with "happier",
    because: "both install the `happier` binary"
  conflicts_with "happier-next",
    because: "both install the `happier` binary"

  on_macos do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-arm64.tar.gz"
      sha256 "1c73386bf9bd4bf82b755859f61b9a53c795536fe65c5516709a4be442d59f53"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-darwin-x64.tar.gz"
      sha256 "614496eab11ec7271e58fcfcc2c5eba022de1f6e7e777e5914295370c4bd0381"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-arm64.tar.gz"
      sha256 "227f41098cb2d3bc34f8766e792051e7c063d3f4feb0eb9fabd8e459cbd98f1c"
    end
    on_intel do
      url "https://github.com/happier-dev/happier/releases/download/cli-v#{version}/happier-v#{version}-linux-x64.tar.gz"
      sha256 "4227d08179b5fe0eac9fa9f71cdd5f8ca891b5921a3774bed7e12f3a77b57f85"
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
