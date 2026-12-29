class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.16.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961673923", headers: headers # ff3_darwin_arm64
      sha256 "cd6a608292d25372ba8e03a32a72a0ed83652fa481e5e2aa1f7446e3dafd3c5d" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961673919", headers: headers # ff3_darwin_amd64
      sha256 "e1588ddec1582d70d3354428d82b9ec43295ae3b2a2cc30134ba343f5b283ab6" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961673914", headers: headers # ff3_linux_arm64
      sha256 "9494f9493ac3e14f68b5c8f043d2a390b08479aaee7650a2f049d9b6ac66125c" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961673921", headers: headers # ff3_linux_amd64
      sha256 "5a58b48efd9f36f79f66b041116be8e1bddd8dee75d72a92d9c5fd8141a6a321" # ff3_linux_amd64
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
