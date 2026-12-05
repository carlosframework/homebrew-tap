class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.49.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.49.0/carlos-darwin-arm64"
      sha256 "5fefc3e1372b8674a0b3ad2c3e6da711b76368bb8a0ed5a8fb33c47726bbb614"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.49.0/carlos-darwin-amd64"
      sha256 "52541630a8971feac3a022f690e9db3b6976a35beada2f92647095b7221e7591"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.49.0/carlos-linux-arm64"
      sha256 "4fdd555f35b6685e8f14aced7b864f2c269b9d7c4fcd8e427675210fe8ec31a4"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.49.0/carlos-linux-amd64"
      sha256 "d438b67b652a5d4954662ed5998ed744542c6da04b76781ccb00d93655aa440f"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.49.0", shell_output("#{bin}/carlos version")
  end
end
