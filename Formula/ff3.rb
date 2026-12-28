class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.14.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961063597", headers: headers # ff3_darwin_arm64
      sha256 "32fd6d0e505f3e853ed859eb7c18255c267dd163381f1c004b68575c02fb3c7a" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961063603", headers: headers # ff3_darwin_amd64
      sha256 "b5b768a93a65f0d8309d17b047697734e93cea7496bb7754579ec86b795f4f8b" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961063600", headers: headers # ff3_linux_arm64
      sha256 "46d175c8dcd9a22cc64a4103c08417e9d85087dc7fe65bfc206e0a652ae0cf10" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/961063607", headers: headers # ff3_linux_amd64
      sha256 "d7298649ad7e745b9a6898affebe6e7fc6b23453e083184fd62eb293cde53ff5" # ff3_linux_amd64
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
