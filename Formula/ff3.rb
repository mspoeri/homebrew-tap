class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.6.1"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959106825", headers: headers # ff3_darwin_arm64
      sha256 "d40d0178b1be6f99c8d5b20568e1ac712572ede30277bc1095be0037529ba00d" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959106834", headers: headers # ff3_darwin_amd64
      sha256 "8b363708b73da9a6534df2b7745828d3c30d823d7b62a8f442103b2c8747bf0d" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959106836", headers: headers # ff3_linux_arm64
      sha256 "c67a909de582035c22e4216ea719365ab1ee1d0aa6632abb7970b2f1e66daf9f" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959106816", headers: headers # ff3_linux_amd64
      sha256 "d7d508c8c13a44bce6cd05b4a14b75c28089eddb9a555f84906ba67d181ae902" # ff3_linux_amd64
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
