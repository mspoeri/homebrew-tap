class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.17.1"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963510647", headers: headers # ff3_darwin_arm64
      sha256 "47d5d3d7b8c53b20fb3fb4f24884f18d5acb3f9baf6152de5b85224925cada46" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963510654", headers: headers # ff3_darwin_amd64
      sha256 "721b72059a4cf4f1a5d66af1fff4c9e7375408335cb680f23188aecccf451446" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963510650", headers: headers # ff3_linux_arm64
      sha256 "783b11f08640d07e8a4f4710939b95be4b3ff4daa7fa6f7fe9c68e5a355e26e6" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/963510653", headers: headers # ff3_linux_amd64
      sha256 "22fe30034c08f413f7afa2d6f1d490f0f3741466f06238d497160faf3ee307f5" # ff3_linux_amd64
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
