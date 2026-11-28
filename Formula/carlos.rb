class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.44.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.0/carlos-darwin-arm64"
      sha256 "40239d19c3b16da4cd3d16ca919c2f7a800e49a2120bfba9ddb2c72bc0836882"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.0/carlos-darwin-amd64"
      sha256 "06db21f7c96a64a591324215a7c82eb9c1b83c6f4d59b75a47f866dbca55285f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.0/carlos-linux-arm64"
      sha256 "336fcc8ab4c9129ad4f886fa2700652de46687352f70f22f8adb6d6fc7c56e2f"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.0/carlos-linux-amd64"
      sha256 "f10df6ca5403682a8a4a8e8bcbe14c0b41a4dcf9ca1bf418955f9aacaae7d017"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.44.0", shell_output("#{bin}/carlos version")
  end
end
