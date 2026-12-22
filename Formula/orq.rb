# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.8"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.8/orq-0.1.8-darwin-arm64.tar.gz"
    sha256 "af0385e34ef839034b91b1c6e4a973e0451f6964ff2bcc34d9f62e3ad83cbbc6"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.8/orq-0.1.8-darwin-x64.tar.gz"
    sha256 "925fad5096e08bef39d1ad758c3ae547912238d579f4bc5fa0cbffaa3b26265a"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
