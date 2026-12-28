class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.7.3"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959675870", headers: headers # ff3_darwin_arm64
      sha256 "0d56dda3aaecaeecafa3cad65a5d28ce48315f3df86e4a3a2559493d56faf452" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959675878", headers: headers # ff3_darwin_amd64
      sha256 "5b3892d581eb1c07872a656a242aa76406271adaddef8d8b6da6a68895dc9323" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959675879", headers: headers # ff3_linux_arm64
      sha256 "e5c4d3fcd5acabb6f0bb2ac35d4bd8d07639050a164d4c2d8d9e917d7ea0097e" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959675873", headers: headers # ff3_linux_amd64
      sha256 "f675251285ad4e25fa3c0a1af91ec268f4a62ee35e1b72bc001efec85431a470" # ff3_linux_amd64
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
