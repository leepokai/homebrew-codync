# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.66.1"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "2f0cdfcaec6c862de29275b961fc00c32e40de59598c3725337025277e02e357"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "32fdd485cd1794ae902ee25d9648f43fbdd993fa8a602e545dc82af841f0a778"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "d52f7aa7a830de43b9dbba0e21832cf151499754c899e4c32acd96c618cc286f"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "2fa583ee371e8f0a928d37c662c42526edd3439b17e7871421a4cd116f42e01c"
    end
  end

  def install
    bin.install "codync-host"
    # Linux: the Remote screen helper. Optional: it needs the system's GStreamer, and the host does without it.
    bin.install "codync-screen" if OS.linux?
    # Linux: the computer-use driver bots act through (MIT, cua-driver.LICENSE).
    bin.install "cua-driver" if OS.linux?
  end

  def caveats
    <<~EOS
      Start the host in the background and pair your phone:
        codync-host install
        codync-host pair
      On Linux, Remote screen is optional: it needs the system's GStreamer 1.20 or newer, and the
      Computers page in the app names what is missing.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codync-host --version")
  end
end
