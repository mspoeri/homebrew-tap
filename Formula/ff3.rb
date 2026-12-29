class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.17.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961842027", headers: headers # ff3_darwin_arm64
      sha256 "3935de31f7612cefda4c640444c7d6d544e0143a6d5c533f57841bf79ac41adb" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961842034", headers: headers # ff3_darwin_amd64
      sha256 "26c5d3b7d91edd88f7936ba2c71a4609ece3b0a95caf11990c9f1bc7654b60a1" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961842026", headers: headers # ff3_linux_arm64
      sha256 "4d99f8c2d99b85de5891cd8fe15461885fb6cd5f0f65583df8a88732ce5e5812" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961842045", headers: headers # ff3_linux_amd64
      sha256 "a49ed3c0e3c1124c10e8906f3c70d92cc1dbf08a1f3bb7374a18708b969e718b" # ff3_linux_amd64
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
