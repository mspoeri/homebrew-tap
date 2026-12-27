class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.4.7"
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
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955053330", headers: headers # ff3_darwin_arm64
      sha256 "13b9a3cec1113ae3ec635ccfc6bda7dcd7bcdf0765c7e90fb008575c4835b240" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955053335", headers: headers # ff3_darwin_amd64
      sha256 "e726acd618693affe18cf54cdb343e686e5f16464a94a1b8bcf766ff0ac9c410" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955053334", headers: headers # ff3_linux_arm64
      sha256 "71892180374920e489ac1589864aaed61e30ce27ac61da06398a1b9fcca5d8d3" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955053332", headers: headers # ff3_linux_amd64
      sha256 "a64e12ae4f86573f522bb3cacc22ab305b7c1e0b95ccaa1cf6eac87cbe0b0344" # ff3_linux_amd64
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
