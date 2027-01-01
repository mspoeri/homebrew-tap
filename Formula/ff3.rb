class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.23.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/986527347", headers: headers # ff3_darwin_arm64
      sha256 "a47d1c69fa03b64fb300e9214ec542d38248c6adfdab02acc4d83ab1b1c31628" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/986527353", headers: headers # ff3_darwin_amd64
      sha256 "c4ba31a641462c12bc99b374d25e4e4a91a6e40956dadb109bb0ebd055e953f2" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/986527346", headers: headers # ff3_linux_arm64
      sha256 "f9a64e714fc6b370ea3420899474f5ef1287b9151394630da58dd682a4cbc4dc" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/986527351", headers: headers # ff3_linux_amd64
      sha256 "55f6b85a0b0e37528d8a3ded6633d7024ce99c09ab7b39c7a4d4f94311dc658c" # ff3_linux_amd64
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
