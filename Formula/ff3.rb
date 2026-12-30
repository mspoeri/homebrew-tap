class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.20.6"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/968494537", headers: headers # ff3_darwin_arm64
      sha256 "c4df985435a593480974b716a916053b09e8bef59eaa7b77a9833bac914184c8" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/968494542", headers: headers # ff3_darwin_amd64
      sha256 "eac51ed296873a8025a38dcdb14c18b86b71b2bc42bc50aeaee4b6c081855d39" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/968494517", headers: headers # ff3_linux_arm64
      sha256 "95da62ad0b4a7a8a9a2e98d07a81354e8ab2709c0a71a0ca50c2ea8af6e284a5" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/968494522", headers: headers # ff3_linux_amd64
      sha256 "64762d512ba612147f956f430120cc2eb3e657557ec00843b317e45c220a26fb" # ff3_linux_amd64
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
