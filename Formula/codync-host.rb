# Homebrew formula template for the leepokai/homebrew-codync tap.
# tools/release-gate.py fills in the version and the four sha256 values (in this order: mac arm,
# mac intel, linux arm, linux intel) of the release it marks latest.
class CodyncHost < Formula
  desc "Host that runs coding agents (Claude Code, Codex, Cursor…) as Codync bots"
  homepage "https://www.codync.dev"
  version "2.67.0"
  license "Apache-2.0"

  base = "https://github.com/leepokai/Codync/releases/download/v#{version}/codync-host"

  on_macos do
    on_arm do
      url "#{base}-macos-arm64.tar.gz"
      sha256 "78f12862b6c80d3f61c89e7b503b20eeaa4877748cc7d4ab226314b662c12f28"
    end
    on_intel do
      url "#{base}-macos-x86_64.tar.gz"
      sha256 "a86379880a1cf06d8045fc822000efab315b143f32722a0edd95519f3904b8bd"
    end
  end

  on_linux do
    on_arm do
      url "#{base}-linux-arm64.tar.gz"
      sha256 "5b926440bf0989261f95e0dc40cd62801c28c3f8efd98d921d6105ced7a1083c"
    end
    on_intel do
      url "#{base}-linux-x86_64.tar.gz"
      sha256 "fc346ee23a0946da605c4851530feb09e0a03f2ff86f212b58abff7e3c64244a"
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
