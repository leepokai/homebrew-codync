# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.63.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "ee5155989a7fa10131036618c67deea67db6231dee61ff61886c000f5e50e6ca"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "f09174a75d2d207fed6ecb548e3432afbe624e473010700f1da08ced70767332"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "f068cdde01c0b7d86d8c1764892eca213538220f3d89773ce31a717ac4f11281"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "c68f0d2aa541292a3da3ab945c41b52e3392b7115b5c4a8d6ea423df042b8b94"
    end
  end

  def install
    bin.install "codync-host"
    # Linux: the Remote screen helper (needs the system's GStreamer and xdg-desktop-portal).
    bin.install "codync-screen" if OS.linux?
    # Linux: the computer-use driver bots act through (MIT, cua-driver.LICENSE).
    bin.install "cua-driver" if OS.linux?
  end

  def caveats
    <<~EOS
      Start the host in the background and pair your phone:
        codync-host install
        codync-host pair
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codync-host --version")
  end
end
