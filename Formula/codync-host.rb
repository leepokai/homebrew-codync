# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.64.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "d7b96210c4c3c83e3bdaed7e6d10c015b8aa30b253acdfbbe652af2120725018"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "e0a2227daf95c69cfa4830e2f0961ea817c4c4e71ad4d5555e29ef837ca57d33"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "8d7de469277ad89c2f869c89d74a29134835cf20c0521cd524c905d6746f9355"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "b22fc782777aaf2df94d94a130af786aa38b63a74ce0bf38fcaebc583cc209d2"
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
