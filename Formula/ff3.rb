class Ff3 < Formula
  desc "Command-line client for the personal finance manager Firefly III"
  homepage "https://github.com/mspoeri/fireflyiii-cli"
  version "0.13.0"
  license "AGPL-3.0-only"

  # The token is optional. Without one, GitHub allows 60 requests to its API per hour and IP address.
  headers = ["Accept: application/octet-stream"]
  token = ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s
  headers << "Authorization: Bearer #{token}" unless token.empty?

  # After every release, the "homebrew" job in .github/workflows/push-main.yaml of mspoeri/fireflyiii-cli updates the
  # version, the asset IDs and the checksums. It finds the lines by the file name at their end.
  on_macos do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960780350", headers: headers # ff3_darwin_arm64
      sha256 "7b4eb7974c2afb320b51fed2c4299bba9aa548f55f7217322b16386ee38de746" # ff3_darwin_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960780353", headers: headers # ff3_darwin_amd64
      sha256 "f2c0201bfd5deeda678ba7b307ca6016b9e8377986cdeb91ae19a113f7c05e7f" # ff3_darwin_amd64
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960780352", headers: headers # ff3_linux_arm64
      sha256 "152e4c325d076b28f5338382e215352b64ea711a7eb6e40474a1f936a267e598" # ff3_linux_arm64
    end
    on_intel do
      url "https://api.github.com/repos/mspoeri/fireflyiii-cli/releases/assets/960780347", headers: headers # ff3_linux_amd64
      sha256 "7d7fbfbcc6918e9014378ac474bbc6cb42dca9aac00f43e274ecd57b6402a4d9" # ff3_linux_amd64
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
