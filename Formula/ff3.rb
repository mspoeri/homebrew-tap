class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.14.1"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961465323", headers: headers # ff3_darwin_arm64
      sha256 "978bd20360d1dc234730d638fef60bb46ec94bd1366f028704e8b99b2b5f1c60" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961465329", headers: headers # ff3_darwin_amd64
      sha256 "64d621f2ad4b06b498ab379e56efd1d5f4f1cc54d928a6f8982db67228f56077" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961465319", headers: headers # ff3_linux_arm64
      sha256 "06fe4d30654601be6e6fa65f334bf3d66d0f407fe178f631df9a2ee955f49001" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961465315", headers: headers # ff3_linux_amd64
      sha256 "bca55be4fa9146a186ad1ed26402c4c55bec33391b5d48a84dcbda77a9898c87" # ff3_linux_amd64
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
