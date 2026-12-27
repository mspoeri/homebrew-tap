class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.4.6"
  license "MIT"

  # The releases are in a private repository, so the download needs a token. Without one it fails with 404, but the
  # formula still loads, for example to uninstall.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954963087", headers: headers # ff3_darwin_arm64
      sha256 "1570a74b2e51d754e5b69def68f5aad2def347204fd36cb6c052eeae09c7913b" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954963073", headers: headers # ff3_darwin_amd64
      sha256 "37772f140039656420ecb97c9591b6f4f5f83efb7907520f0e0be1e5e2933508" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954963090", headers: headers # ff3_linux_arm64
      sha256 "40848b985146d36fa68ee8ae85af474ccb629c74daa15e853c474d44001cbd1f" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954963084", headers: headers # ff3_linux_amd64
      sha256 "c97b96a6b1484d0144b4542fc165186adc6ec0fd34f4ef24f49fe7bfdcd9cab1" # ff3_linux_amd64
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
