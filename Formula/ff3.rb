class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.18.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964608981", headers: headers # ff3_darwin_arm64
      sha256 "8167ef9be2737349580fb2c77ec5a73dff092047dc33f2c1b5c47f25cc8ba043" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964608979", headers: headers # ff3_darwin_amd64
      sha256 "eed810a4e5ecf4513d4f9b0e04124cb442757e3589ec1cc9a563235ac73590b3" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964608974", headers: headers # ff3_linux_arm64
      sha256 "a5059a47727230126891bb17957057bf6e64166f48973177e89a783b10ea58b2" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964608975", headers: headers # ff3_linux_amd64
      sha256 "03146f5dd228958ff33e64d1f5b11f94472fff44f5d813b86fcd708a847a249c" # ff3_linux_amd64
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
