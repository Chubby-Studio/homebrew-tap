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
  version "0.1.1"

  depends_on :macos

  on_arm do
    url "https://api.github.com/repos/Chubby-Studio/orchestra/releases/assets/922867690",
        using: GitHubPrivateAssetDownloadStrategy
    sha256 "07cc65b532761889072d5f739074ef5f826797b2c842ca8fa68771ab0be43dde"
  end

  on_intel do
    url "https://api.github.com/repos/Chubby-Studio/orchestra/releases/assets/922868510",
        using: GitHubPrivateAssetDownloadStrategy
    sha256 "8f4e5fa5336cdbb3718a9b4264b9647adaf685d88f21e252f715a81173ff3a62"
  end

  def install
    bin.install "orq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/orq --version")
  end
end
