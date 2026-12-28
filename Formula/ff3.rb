class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.10.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960095972", headers: headers # ff3_darwin_arm64
      sha256 "8d2f7408c73f7ea1df6c80020c52cebe0ddc0a659bfd9443c60d07330deec6f0" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960095970", headers: headers # ff3_darwin_amd64
      sha256 "3d189c6ecf75e7f618d3c67e35ade16d39f0add4acf9a7162557347512300974" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960095976", headers: headers # ff3_linux_arm64
      sha256 "688e0ee9b7b1fa28a8722488dfc3260a2d5c5af436fb8f6fe6d1f6715d16d27a" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960095969", headers: headers # ff3_linux_amd64
      sha256 "95803ec8fc27df62e88a54b6ff10592f2716bb086b13f52c3e165f264aad98ec" # ff3_linux_amd64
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
