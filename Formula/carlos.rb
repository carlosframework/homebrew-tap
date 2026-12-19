class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.64.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.64.0/carlos-darwin-arm64"
      sha256 "4061315cab310103d4935039f0217634c3654ff7fc7f227d90285b8b9755ff64"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.64.0/carlos-darwin-amd64"
      sha256 "eb50dddba861dc0497ed7025a64945eeddc05f42637a8939769a8f8e5380ea0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.64.0/carlos-linux-arm64"
      sha256 "bc048d3a90029b3e058f5402c3b47972d84d9fd216f2df33084fd44bd0fb9bab"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.64.0/carlos-linux-amd64"
      sha256 "67dd59b0e7fc5271a9639a27601d9887ffa2c6c86c0fdcd5a18beb172321a3a2"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.64.0", shell_output("#{bin}/carlos version")
  end
end
