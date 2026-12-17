class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.63.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.0/carlos-darwin-arm64"
      sha256 "47f4532b743ed5ee3a2d65f120b1eb466dd812cfff2f2c49136cc2dd711de531"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.0/carlos-darwin-amd64"
      sha256 "9921e5f88544e65860a15d843d7b7f703f83d12460d047030fc8e49900481ae6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.0/carlos-linux-arm64"
      sha256 "d30b0228ef0165893d911e154ce7057ba211611141c45a20ce8979ba2edc4853"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.0/carlos-linux-amd64"
      sha256 "05437794128792e7217236f514ab5f7f478dfc8a10ef4a2bc99776be7649e29a"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.63.0", shell_output("#{bin}/carlos version")
  end
end
