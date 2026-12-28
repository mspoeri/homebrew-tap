class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.15.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961550595", headers: headers # ff3_darwin_arm64
      sha256 "2a76a34c53049d8d7be6cf7e5811d6a0e2d17de31bae2f7a2a916849ac6bc018" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961550591", headers: headers # ff3_darwin_amd64
      sha256 "b7850d5d41ab8414dff49dbddbb4bfc6d31de83bceb18b890107a4f9e42d2c05" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961550590", headers: headers # ff3_linux_arm64
      sha256 "67f06b1cde40c04eac5efa67baa95a0b48e8602912af523a9f17803009aa3db6" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961550589", headers: headers # ff3_linux_amd64
      sha256 "1018032ad2032595ff55fd437d7ed038d70d68dad0f52b38c650f74ae65caf59" # ff3_linux_amd64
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
