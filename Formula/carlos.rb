class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.54.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.54.0/carlos-darwin-arm64"
      sha256 "43ace0ce2ca6ae231ef184a0b651869e08609fbff314a91a001cb4a53961b868"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.54.0/carlos-darwin-amd64"
      sha256 "a90422cf4e3985ab348616694812a89d86c672c6159861279f919605feff7c2c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.54.0/carlos-linux-arm64"
      sha256 "d6128d90b196de983077f916efbb129fd6e7d33f2dd7aee7008eebc1f1254604"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.54.0/carlos-linux-amd64"
      sha256 "03ab9a7bb1974f75a55beb32fcf0b423aa4dd3761993559eebffb38ebb7fe2ee"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.54.0", shell_output("#{bin}/carlos version")
  end
end
