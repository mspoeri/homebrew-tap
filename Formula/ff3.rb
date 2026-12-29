class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.20.5"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966477692", headers: headers # ff3_darwin_arm64
      sha256 "4e11ec4321e49aeaa2382f9b492ad7996f5575d2dfea2c86c8d467b570dd21de" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966477685", headers: headers # ff3_darwin_amd64
      sha256 "854de63b25aa7c2f1d0958582002019326051207409b336593d404c9de8ebc52" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966477695", headers: headers # ff3_linux_arm64
      sha256 "1fe74ec76f9c2414398a9dfc86ed416f4fd1ac21f866e09517b56d3ffb31f898" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966477689", headers: headers # ff3_linux_amd64
      sha256 "23f24a6ff817accef277f2e528748a65d049d8e00f9df88e6a9f0c69af255b55" # ff3_linux_amd64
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
