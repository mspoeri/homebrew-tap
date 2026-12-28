class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.4.8"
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
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955182290", headers: headers # ff3_darwin_arm64
      sha256 "f3ea4e1c181b4320171b8f47d66f12664629e2c8a45557af1484db3452458b1c" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955182289", headers: headers # ff3_darwin_amd64
      sha256 "5181626c6ee1fdf2b96465b974c0ffb3366865f3314ff0ff3d8bde272b9c4b06" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955182295", headers: headers # ff3_linux_arm64
      sha256 "448d0f8982083a1f3b63805f4ce66640e95b0b5522fc20c5c51a096f8aafa53b" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/955182286", headers: headers # ff3_linux_amd64
      sha256 "ddc1497e28d0b023ff58b2ce1527f5f901498fed5ccf3dd1f46f92dde9d253b6" # ff3_linux_amd64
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
