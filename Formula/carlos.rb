class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.78.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.78.0/carlos-darwin-arm64"
      sha256 "7869608c680bbe1f497aa2544ed0407fcd442d02143e88288f0a157741ae7d3c"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.78.0/carlos-darwin-amd64"
      sha256 "6719dde90c77445d5d332e89d4cb536faf0d9370ddd2d0be26bb41ab69f4d82b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.78.0/carlos-linux-arm64"
      sha256 "e3cc490e6d4c8f5313434e54f9371a9ec079169b2da471c084b0ceccc5a24c8a"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.78.0/carlos-linux-amd64"
      sha256 "d37ba959938789e9fe08f2d1fc4e5d43571f99177b92f8951a0aa565bc875d87"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.78.0", shell_output("#{bin}/carlos version")
  end
end
