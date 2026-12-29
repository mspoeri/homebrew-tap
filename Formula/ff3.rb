class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.17.2"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963810071", headers: headers # ff3_darwin_arm64
      sha256 "2f6502c73459d428c21f3b53d8e1f0eec395d79123b85f2cd2af9ac5f6b75179" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963810074", headers: headers # ff3_darwin_amd64
      sha256 "2c8a8af7aa589b57ee472e8d00ce0d710dd6ed628c2d9b31fde18edc1a4b1d6b" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963810075", headers: headers # ff3_linux_arm64
      sha256 "19013c4850a1d98e2b6461170f52cb2ab0f2f959b98542de44ec2506b52c90af" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963810079", headers: headers # ff3_linux_amd64
      sha256 "5e6de49d1941a330fa38699ee4baf14696495e5c7222fbbf9827feccdf387962" # ff3_linux_amd64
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
