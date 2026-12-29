class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.17.3"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964301121", headers: headers # ff3_darwin_arm64
      sha256 "5ff0b9b1b757f36e9545c8e70815e1da96a086b5fb345c6e2999837fc78e9751" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964301123", headers: headers # ff3_darwin_amd64
      sha256 "96724dc80d06952a3a8124add8e5a25158a0fc37165fbc01fc3304934a7a95a3" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964301115", headers: headers # ff3_linux_arm64
      sha256 "828a906820169cd9b86baec02b0dc5723087dd04f81da8914d4fa668839c0788" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964301120", headers: headers # ff3_linux_amd64
      sha256 "854e114f86ba36f266633d2fb17375b101c9eac60ab71192f0d9ce29bdf00ea7" # ff3_linux_amd64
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
