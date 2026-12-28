class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.7.2"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959586985", headers: headers # ff3_darwin_arm64
      sha256 "c802e4f15aefad5012c48cd16f3f1e79d6f82d3e01436b0abfc89a71ff1854f5" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959586983", headers: headers # ff3_darwin_amd64
      sha256 "75e95ae9456a5fd6f026c7392fe381c0abe02809937152a31698f3bb04cf52a7" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959586984", headers: headers # ff3_linux_arm64
      sha256 "44e73a7e508f2a00b9e53aec9c42bd2e695080e0fe119254ea710ab0db104761" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/959586976", headers: headers # ff3_linux_amd64
      sha256 "74b0381d2c1bfa9ec4bd2b4d99b584a4f0797d4a6461c2fa774914d9c3c861c7" # ff3_linux_amd64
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
