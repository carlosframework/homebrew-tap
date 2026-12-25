class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.71.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.0/carlos-darwin-arm64"
      sha256 "0863a7331b0b7e397f8cb68903f86ea20e61c6ab742cf2c6d22962313ab9337b"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.0/carlos-darwin-amd64"
      sha256 "159c0aab9c1618442eb47d0f5c6ef71c62164942a5b8724875bcb11998381aaf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.0/carlos-linux-arm64"
      sha256 "bfbbf2c7f6aef8b6c411df70d39ce3d83400f0a5a031311a69dc8d3f866fb31c"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.0/carlos-linux-amd64"
      sha256 "836e95362a4d29b962e0f34f4f43a68a73cf5d9272a6a5c67495cff3cdc6cfd4"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.71.0", shell_output("#{bin}/carlos version")
  end
end
