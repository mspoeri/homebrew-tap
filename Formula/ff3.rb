class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.20.2"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966085698", headers: headers # ff3_darwin_arm64
      sha256 "8ed2e6ee9242cae21d5538484d9477c41bc3d79e05e3eeb5deb0c1f6e8859619" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966085711", headers: headers # ff3_darwin_amd64
      sha256 "c2256ecffa7d86c9d53ae55503c8cef9efcd46749b54e91dea8f74fa689e35c7" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966085709", headers: headers # ff3_linux_arm64
      sha256 "83c7f23479659bb8f238cf65bcd739ab2c4a151b323e59ee0f864d0e32be1868" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966085707", headers: headers # ff3_linux_amd64
      sha256 "796e9fe26c94412cecc311679cf853e1f9f57c7da90cffcff51f57c689a32d54" # ff3_linux_amd64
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
