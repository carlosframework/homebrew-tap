class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.50.1"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.1/carlos-darwin-arm64"
      sha256 "1e85cd6fd68df448af68accc1eaae167a849cc4448db8d88e6147b0a949071f2"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.1/carlos-darwin-amd64"
      sha256 "85bc3b480dc8607ff4be9911e4a65ded692ca9d43e20843cf98d61368ac2ad75"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.1/carlos-linux-arm64"
      sha256 "730d9a69590853f35ff7e60923adfd8b27cd4e083a45a7cf97bf7ed22042d497"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.1/carlos-linux-amd64"
      sha256 "2063a0b21ece6674cd30aa7a12e01c83463b5bc1197dd0ce2bba3dc220ede214"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.50.1", shell_output("#{bin}/carlos version")
  end
end
