class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.53.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.53.0/carlos-darwin-arm64"
      sha256 "6d04b9eca0f806a90b97191331d65df553a6e3d9757911cf89a178eaeb03f091"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.53.0/carlos-darwin-amd64"
      sha256 "419cff101a0e4ef4977386b0476467571368e3b129c18cc8825eff3b4959f24c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.53.0/carlos-linux-arm64"
      sha256 "98a9ba22d8b728bcb1b30e63522b7bb20fe6360e52829758d8568d4b91f8de8e"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.53.0/carlos-linux-amd64"
      sha256 "0223384c908e93b92985dee8317ccb10289adbba60c4c254cb87c1729c4af5b7"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.53.0", shell_output("#{bin}/carlos version")
  end
end
