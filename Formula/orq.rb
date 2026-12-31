# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.11"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.11/orq-0.1.11-darwin-arm64.tar.gz"
    sha256 "081c5b9403e79d74431790386cf99640ba02c27945fc3fe1ce9c245bdab2531b"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.11/orq-0.1.11-darwin-x64.tar.gz"
    sha256 "ad0d6db8be0d5302712bb948c257c3ba857476015c29754e77378b69e9137390"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
