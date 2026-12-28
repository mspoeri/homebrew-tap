class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.5.1"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958886210", headers: headers # ff3_darwin_arm64
      sha256 "9cc1c7bbe5973b5666b7bb4bfa0401f56844019d351e0f312d461d388add0613" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958886209", headers: headers # ff3_darwin_amd64
      sha256 "5e26126213aafd0cbcf5fc3c7e54856127ec1ead3f5a73778b8389ae58afba50" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958886211", headers: headers # ff3_linux_arm64
      sha256 "0d4733b47b7d1fd01441f1463ff7f9562bf0cca080ae1eb3a9b6347e717c6f91" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958886216", headers: headers # ff3_linux_amd64
      sha256 "48b875e80ee61a437f4dd57e148709afcf572377992990dd04ea30aa3ce64bf6" # ff3_linux_amd64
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
