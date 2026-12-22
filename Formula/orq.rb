# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.5"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.5/orq-0.1.5-darwin-arm64.tar.gz"
    sha256 "33a3eff7162611f5ad61f5311feb91a3c26c9182bfb28bccb979d6e390bd08cb"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.5/orq-0.1.5-darwin-x64.tar.gz"
    sha256 "850bcc65add06de16c9af1af4f29eedd875a90f4f083380d1ea9bb1b7621b0f2"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
