class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.44.1"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.1/carlos-darwin-arm64"
      sha256 "1320d99569c6a9e02735286cd9b4bac22740a5be1f143a94608631e3e3a07e1e"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.1/carlos-darwin-amd64"
      sha256 "adadb030445c0992d22d483356cf6a17a3d8560013da1596fc948b34f895a3d0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.1/carlos-linux-arm64"
      sha256 "a41afd353475761675caf5de8813241216c339141197c6e8af2c8bfe8ed62526"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.1/carlos-linux-amd64"
      sha256 "fa79e0930189e59873d2f865b09ac307d40658594897db62d3416be2e7c3432f"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.44.1", shell_output("#{bin}/carlos version")
  end
end
