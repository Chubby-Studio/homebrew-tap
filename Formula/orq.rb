# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.7"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.7/orq-0.1.7-darwin-arm64.tar.gz"
    sha256 "c126ddba118baa66ccc825a11cb2124e0707f7cd949d0e6fdf7364011b4d24a9"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.7/orq-0.1.7-darwin-x64.tar.gz"
    sha256 "10c9a4f290fda8c6dfb3d2f02370b57d01885e4a906538934569fe81db8c705e"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
