class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.9.1"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960012969", headers: headers # ff3_darwin_arm64
      sha256 "43c021d9d7acb21d4e5ed5b0bee0b57559ce3361f8f6847f307ccc160bfd2ece" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960012971", headers: headers # ff3_darwin_amd64
      sha256 "061807b8972784589f40831e2ac3cf7c952e7bfb528b3a5702d6a80142b122ce" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960012972", headers: headers # ff3_linux_arm64
      sha256 "1ca9f2adc0e8ec9f658cc6402ce6aecc2cb8cf867954a6ee3b937f2f4d3640f7" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960012975", headers: headers # ff3_linux_amd64
      sha256 "554db311cef226dab9f43dc2741e17a23eda01bb44dea8633dc6b3db087b2268" # ff3_linux_amd64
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
