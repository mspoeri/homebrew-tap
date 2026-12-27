class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.4.5"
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
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954883750", headers: headers # ff3_darwin_arm64
      sha256 "7792c207387e1a3f35b7dd79a824a0362277030e63ab846216e2f14a080f4d5f" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954883761", headers: headers # ff3_darwin_amd64
      sha256 "b1344ff5815c02ebd3cdb11e8d4cfd36057730b3eea4403cabd4ea3b6c22e88d" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954883762", headers: headers # ff3_linux_arm64
      sha256 "78429310cfba70b8eba6eede5e8df245419ebbda51d76eaf08deb7537234c574" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/954883758", headers: headers # ff3_linux_amd64
      sha256 "363432e02b233d9b31064cb6e3d5bdf3101ef1f844c5e60c64eac7ba361c6c70" # ff3_linux_amd64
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
