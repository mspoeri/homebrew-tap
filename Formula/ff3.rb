class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.7.4"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959765565", headers: headers # ff3_darwin_arm64
      sha256 "e72132dd5441319d0e496e8b9312a7d18a2ab6a3803414eeeddaf95a24628987" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959765566", headers: headers # ff3_darwin_amd64
      sha256 "e2450a65524392ce41a35bf2af6ba05b2f143956653c911ab784b1f354d04e68" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959765567", headers: headers # ff3_linux_arm64
      sha256 "ab46f6d2db60c37fafce3189d6d1a156602a76d90518d5fda03806e136c659b5" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959765561", headers: headers # ff3_linux_amd64
      sha256 "8cc13a27383c816bbcc8f53e9bed83b250ebb95014b80582ae67dd9f6c3affea" # ff3_linux_amd64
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
