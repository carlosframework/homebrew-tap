class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.68.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.68.0/carlos-darwin-arm64"
      sha256 "c238e1cf0df77243deefb1ff4064682612cc2dcc33588ed406870a8933459939"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.68.0/carlos-darwin-amd64"
      sha256 "ade0ff12be364f3bb58acdacee3becc220cc7ef3580bcd376ddd6198e9cfc6c3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.68.0/carlos-linux-arm64"
      sha256 "e92af5c2abb1583956376328ef36df04ea5df7fcf8f1ee045a144a51b24f5af1"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.68.0/carlos-linux-amd64"
      sha256 "56bb8e55cd63fbecaee0505abf6b222d31687376f3bc145dc1b67746e210a318"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.68.0", shell_output("#{bin}/carlos version")
  end
end
