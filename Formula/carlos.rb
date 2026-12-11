class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.57.1"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.1/carlos-darwin-arm64"
      sha256 "b336ff3a4a340854fc3af266ac55212062da9d8c781b61c0ca475e377a72f4e5"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.1/carlos-darwin-amd64"
      sha256 "f4398ff5030531d8cddba944152a0451a6009ebfad6a9190ff5a713a62cde06f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.1/carlos-linux-arm64"
      sha256 "2d4346766eb5f74e8dda300a72a2cd0066042a014c64ee2fe14d87cd03b51fc7"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.1/carlos-linux-amd64"
      sha256 "e7f076505e84087b518e6a9dc7226de81dde82644e5247cde8eda4288e46a156"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.57.1", shell_output("#{bin}/carlos version")
  end
end
