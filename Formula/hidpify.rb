class Hidpify < Formula
  desc "Force HiDPI on macOS external displays via a virtual display"
  homepage "https://github.com/raeseoklee/hidpify"
  # Ships a prebuilt universal (arm64 + x86_64) binary rather than building from
  # source: `swift build` needs an up-to-date Xcode Command Line Tools install,
  # and an outdated/missing one fails the install outright. The binary is ad-hoc
  # signed at release time and its signature survives Homebrew's copy, so no
  # toolchain (not even codesign) is required here.
  url "https://github.com/raeseoklee/hidpify/releases/download/v0.1.10/hidpify-0.1.10-macos-universal.tar.gz"
  sha256 "a6a9ef3a48aaeb40b59151eac4f252e286faf050ee4084c57cc19195275e880d"
  version "0.1.10"
  license "Apache-2.0"

  depends_on macos: :sonoma

  def install
    bin.install "hidpify"
  end

  def caveats
    <<~EOS
      hidpify uses a private CoreGraphics API and a per-user LaunchAgent.
      To run the daemon automatically at login:
        hidpify install-agent

      Streaming mode additionally needs Screen Recording permission and is
      experimental — mirroring (the default) is recommended for everyday use.
    EOS
  end

  test do
    system bin/"hidpify", "list"
  end
end
