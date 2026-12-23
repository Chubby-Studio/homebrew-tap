# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.9"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.9/orq-0.1.9-darwin-arm64.tar.gz"
    sha256 "4b9f0203ce9ee928ee21127b8bf4d0025955b08480b0434c31979b6e57848cef"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.9/orq-0.1.9-darwin-x64.tar.gz"
    sha256 "35568290faaef404400d6180950dc3b8e11669ec05607d0e4fde16a389a9c79a"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
