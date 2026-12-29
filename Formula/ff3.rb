class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.20.3"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966135419", headers: headers # ff3_darwin_arm64
      sha256 "884e014bcf1fa5e4db3a75e1e1ebe0aef8a21208c5d84120ed1eee9c1b9b9b06" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966135431", headers: headers # ff3_darwin_amd64
      sha256 "55c31979d803f9e62372dd538e3bf30754c7d9268f05a0931c621b811a509936" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966135426", headers: headers # ff3_linux_arm64
      sha256 "441a02ef628e4f862324f4e6bedab897651a3b85eeac2cbaa38ed1ef1cfd4c38" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/966135440", headers: headers # ff3_linux_amd64
      sha256 "87c380ef94f450c7240aef57fe74d478d1624a22a21d0c7d3a7d10abfb600ed2" # ff3_linux_amd64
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
