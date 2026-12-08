class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.56.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.56.0/carlos-darwin-arm64"
      sha256 "551226b32b8cbacbc1b5aec11625816f03abeecbc5f5c2fb5b7cd61a729522af"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.56.0/carlos-darwin-amd64"
      sha256 "40587ae7e68a5975e54b827ff5eb0747c0b99540b162afa7c23192b242a0f6c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.56.0/carlos-linux-arm64"
      sha256 "1807322d99997b2221d5698887f26a59295c7504c4093bb8de7ba980f442c0f0"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.56.0/carlos-linux-amd64"
      sha256 "75987c728e5b7509be73e9555cf7b5b9ef01144f81997f1d2aef51fe356df84a"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.56.0", shell_output("#{bin}/carlos version")
  end
end
