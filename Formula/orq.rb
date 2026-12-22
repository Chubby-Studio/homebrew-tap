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
  version "0.1.4"

  depends_on :macos

  on_arm do
    url "https://api.github.com/repos/Chubby-Studio/orchestra/releases/assets/923226152",
        using: GitHubPrivateAssetDownloadStrategy
    sha256 "86954cd19fb263d1aad832d16ce6a16453abbc04e0dc51aede78ba4a420534dd"
  end

  on_intel do
    url "https://api.github.com/repos/Chubby-Studio/orchestra/releases/assets/923226857",
        using: GitHubPrivateAssetDownloadStrategy
    sha256 "5960f7ac1d0c6cd2187609b91d8a0c591eb527de7f8ecc62a04da6a2afd8ec44"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
