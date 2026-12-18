# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.64.3"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "087287ff28ec2d68d2b3c32948a1d6a6200c57fa07c30de98bdc4959d8588c08"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "39dc9a27592a4dacf998c50b3eb9f7af218342a1a3801de61ae5bf588ecad15e"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "53a197f159cfda02d8683aae9a99e55a2beafcac01e4f3458940851462f4e7fb"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "a4402c8da622749b0ca1da45cef115a623343f720eaea48bba59e1b81071e5c1"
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
