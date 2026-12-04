class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.47.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.47.0/carlos-darwin-arm64"
      sha256 "4cd805327993bfe64f868b41556c8747d21ba258c8181a33a3030fd65405d115"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.47.0/carlos-darwin-amd64"
      sha256 "cf1fe187be58b334208f6df4441bbbd8967057e0f7b532cc67d088af91a093ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.47.0/carlos-linux-arm64"
      sha256 "18f8836ec44e24728373d11559ace1554f1a6049530d0acec7932a40b14b7326"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.47.0/carlos-linux-amd64"
      sha256 "6091fb765e5516d27824e7b06f959f89bf2ce7b59dd49e182f1f62bdabb5b84a"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.47.0", shell_output("#{bin}/carlos version")
  end
end
