class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.5.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958716926", headers: headers # ff3_darwin_arm64
      sha256 "b96f708acc08140da32ba8fa2b38a1eabd183fa922bdccac41bd9f6437ca90aa" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958716951", headers: headers # ff3_darwin_amd64
      sha256 "cc05b7cce3eb298bd67b171cf6efaf17ed6508df2a427b2b1b9811e8c29a557c" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958716925", headers: headers # ff3_linux_arm64
      sha256 "e48edef528f2f9f9a3cebd7a9d921537671aa98d1b17ccecd42eeb677c2a275e" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/958716934", headers: headers # ff3_linux_amd64
      sha256 "612bc1407bafcb6e686952c905ecaad947042ac40c5d66ea55696acc47b0eb47" # ff3_linux_amd64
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
