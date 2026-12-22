# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.6"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.6/orq-0.1.6-darwin-arm64.tar.gz"
    sha256 "44f749fbf06e8a853b2333e085c079da6cac91630b6fff648db6f9f71af5ee06"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.6/orq-0.1.6-darwin-x64.tar.gz"
    sha256 "526a660e1cdf4ea4115a9d038042ff04c35c3596e6d58a71d3cf07dc273a84ff"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
