class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.76.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.76.0/carlos-darwin-arm64"
      sha256 "027fc9c966bd8a3f86b017999ccd8b7192655bb3237bbd461c52139906e7b02d"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.76.0/carlos-darwin-amd64"
      sha256 "194a5f0155ab042a46ad6aa8608fd5c8fa774f8f06df89fd5a430befa59d244f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.76.0/carlos-linux-arm64"
      sha256 "5f49b2b3a663c0463edb3ee670ffbdd89055a675475b6e29257125e4c8502215"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.76.0/carlos-linux-amd64"
      sha256 "789f89cf9492205cfbd1406da93def0d28ed5e76215956780377ec0573132a83"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.76.0", shell_output("#{bin}/carlos version")
  end
end
