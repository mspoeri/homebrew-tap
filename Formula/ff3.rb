class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.4.4"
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
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/949970899", headers: headers # ff3_darwin_arm64
      sha256 "f80a5eef0205ba2eb1b9e1317350ec61205522875a7e7375ba975a9b87429c48" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/949970909", headers: headers # ff3_darwin_amd64
      sha256 "49cbd7d47511f99e75577014f38fe1e1c1bd73aaee9df97bac6372542494a02b" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/949970906", headers: headers # ff3_linux_arm64
      sha256 "f4f6b4ae2658dd9253b9fd0824ff152492c30ff8ed7532b36266c341ebdbf5c3" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/949970910", headers: headers # ff3_linux_amd64
      sha256 "a42a510119953371d7fc5ccc9653ccffc6f211f56d1a5a82e2556deb19ce2dee" # ff3_linux_amd64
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
