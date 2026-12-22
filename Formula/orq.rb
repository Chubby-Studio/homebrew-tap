# Written by cli/scripts/release.ts in Chubby-Studio/orchestra on every release.
# Do not edit it here: the next release overwrites it.

# Release files of a private repository only download through the GitHub API,
# with a token. Homebrew finds it in `gh auth login` or in
# HOMEBREW_GITHUB_API_TOKEN. It is read when downloading, never on load, and
# goes only to api.github.com, not to the storage it redirects to.
class GitHubPrivateAssetDownloadStrategy < CurlDownloadStrategy
  def _curl_args(request_url = url)
    return super unless request_url.to_s.start_with?("https://api.github.com/")

    token = GitHub::API.credentials
    raise CurlDownloadStrategyError.new(url, "Sign in to GitHub first: gh auth login") if token.blank?

    super + ["--header", "Accept: application/octet-stream", "--header", "Authorization: Bearer #{token}"]
  end
end

class Orq < Formula
  desc "Orchestra on the command line"
  homepage "https://github.com/Chubby-Studio/orchestra"
  version "0.1.0"

  depends_on :macos

  on_arm do
    url "https://api.github.com/repos/Chubby-Studio/orchestra/releases/assets/922811258",
        using: GitHubPrivateAssetDownloadStrategy
    sha256 "fd6db89f8fa83712c76174cfff2bb0562180f739c240b264ba8207835cbd6541"
  end

  on_intel do
    url "https://api.github.com/repos/Chubby-Studio/orchestra/releases/assets/922811835",
        using: GitHubPrivateAssetDownloadStrategy
    sha256 "b80e24fab49bafdac5d776672b45aacc5fb603606cb5d2d928dd4a575d267034"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
