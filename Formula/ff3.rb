class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.9.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959938551", headers: headers # ff3_darwin_arm64
      sha256 "915e11283da9aee3649c5bf8ff4bd7b769741bd7fdd62e4598965f19cfb605d0" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959938550", headers: headers # ff3_darwin_amd64
      sha256 "57a604c00f006f0ceb58dced4efb00022a9faa4dfc85c6bf28a9c9a9ecd35490" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959938561", headers: headers # ff3_linux_arm64
      sha256 "2ee7357a440e02a80da21786684530ce93fcfbaf6d7d56cd47146341eb86ec35" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959938546", headers: headers # ff3_linux_amd64
      sha256 "b8ebae9101ee94847b43926190f254afdc465ae1e4ba403386a149c75a4b6e46" # ff3_linux_amd64
    end
  end

  def install
    # The download is the bare program, not yet executable
    bin.install Dir["*"].first => "ff3"
    chmod 0755, bin/"ff3"
  end

  test do
    assert_match "ff3 v#{version} ", shell_output("#{bin}/ff3 version")
  end
end
