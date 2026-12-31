# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.10"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.10/orq-0.1.10-darwin-arm64.tar.gz"
    sha256 "a071e6c2217fc37625428aa5dd5c950156a71903b5549d5f1b7051f4c5d50eab"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.10/orq-0.1.10-darwin-x64.tar.gz"
    sha256 "5780dc47567e467040698b9f056ea5fd044522f1b6c6631afb36a8c806ca107b"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
