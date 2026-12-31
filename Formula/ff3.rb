class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.22.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/975026990", headers: headers # ff3_darwin_arm64
      sha256 "6fbcab71376f679841b172ff8da6e0f5ad8bdd512d4ea386cd76121ca7c449cd" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/975026986", headers: headers # ff3_darwin_amd64
      sha256 "c09168be6659eab3532c147a8e9d9b7a200ee9ff1bcb323b0fdd5e82da31549c" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/975026976", headers: headers # ff3_linux_arm64
      sha256 "160e429ab0b0d63e9b8a18a86456a74cc4297d4284747051bcb419b9c96a0ee7" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/975026998", headers: headers # ff3_linux_amd64
      sha256 "ad911956e1392d8dc8cf5b3994d018c41f4ccd18648cbad884d4c3165a62f77d" # ff3_linux_amd64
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
