# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.12"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.12/orq-0.1.12-darwin-arm64.tar.gz"
    sha256 "08a16b49c689fd97c51948e3ce3923ed2068c3562350e4180032800288470c88"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.12/orq-0.1.12-darwin-x64.tar.gz"
    sha256 "8198948cf00d26d207e40c4f0a465b0d0cdaa3e13106cc29c43fb569e517fff6"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
