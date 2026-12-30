class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.21.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/974448569", headers: headers # ff3_darwin_arm64
      sha256 "f2001c4c1ce8524dc0fa459a0adc5ad01dd66f709dd313340be6794372593e39" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/974448567", headers: headers # ff3_darwin_amd64
      sha256 "9746817bd01ba59e0651416afc7556c310ae4bba7567c6cf55af1b2aa822bfe8" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/974448577", headers: headers # ff3_linux_arm64
      sha256 "90a16ae2cef99f39e3bd57e51878f9a0f1e4b82b9c506207f7bd343f0b7e4127" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/974448568", headers: headers # ff3_linux_amd64
      sha256 "dfd0aa62ae72c430784aab2286c583d3df822acfd9e17badbe0d0e8d48f5b723" # ff3_linux_amd64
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
