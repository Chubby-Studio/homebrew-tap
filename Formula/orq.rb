# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://chubby.studio"
  version "0.1.13"

  depends_on :macos

  on_arm do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.13/orq-0.1.13-darwin-arm64.tar.gz"
    sha256 "fd5d2428d68211bc5532822f4349468375d92859393210aea01c4addf31f412f"
  end

  on_intel do
    url "https://github.com/chubby-studio/homebrew-tap/releases/download/orq-v0.1.13/orq-0.1.13-darwin-x64.tar.gz"
    sha256 "4ec1fd181cab881f0582ab7aec6eefc53ac6684316e0c1965b08c50cf29d4ba0"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
