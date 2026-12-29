class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.18.1"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964806271", headers: headers # ff3_darwin_arm64
      sha256 "3ce4ad1d2d95e7c7550bddc55e37fca23035276e9660e20300aa5b75b9c9993a" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964806270", headers: headers # ff3_darwin_amd64
      sha256 "f648a496dda818838b704127986c683bfa90d3181d44365c915205eb1533b1c5" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964806260", headers: headers # ff3_linux_arm64
      sha256 "ae2c5537ba66b88fc95be208f2ea62945a2361dc9aaaeb6cb5598f283e03db88" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964806266", headers: headers # ff3_linux_amd64
      sha256 "b88272501bbb7dfc84f55f4f5c41ca075b677de0931db352fd228b0fc5176e2e" # ff3_linux_amd64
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
