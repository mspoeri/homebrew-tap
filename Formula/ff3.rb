class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.12.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960454749", headers: headers # ff3_darwin_arm64
      sha256 "3cf7aea4ede2344d789b0fcee36332a5cf7a0cc0f636f2f3816900c167ddcacd" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960454750", headers: headers # ff3_darwin_amd64
      sha256 "b2e1d28a2adaf7fb8cb5ea1aa6af462eb36a2c0d2c9c80c06dbc23aacaac8384" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960454752", headers: headers # ff3_linux_arm64
      sha256 "0c5506ce805278a77930e8968d1823fb7ae2b0bfa34d2621e3a34593215ec471" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960454751", headers: headers # ff3_linux_amd64
      sha256 "9be5ca7f69b036327bad6730e93116691e103295dd156910d474a594802b4d66" # ff3_linux_amd64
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
