class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.18.2"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964949874", headers: headers # ff3_darwin_arm64
      sha256 "ff9cb07ef93c7e8dbcb06da9c84a77a88064821c93b9d75a13533ac04e7980ce" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964949870", headers: headers # ff3_darwin_amd64
      sha256 "faae0ce3e706f0b4833d35645ecd2ef0010f1bfbe5bc15c627b6da17ccca13fb" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964949877", headers: headers # ff3_linux_arm64
      sha256 "c44e7a18f998aa463442f00b8f60bd8ac97fb21f6a51a73ef94028b6806a3d34" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/964949875", headers: headers # ff3_linux_amd64
      sha256 "04cda46e906173548797276ea3c43f8669104ac0d13ff83d994b1f54b1505e4a" # ff3_linux_amd64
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
