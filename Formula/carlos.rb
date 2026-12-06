class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.50.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.0/carlos-darwin-arm64"
      sha256 "2493ebf85a5b4fe169250923b88ce56c8a0b5ae2977a9f78b30bf9d283bae067"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.0/carlos-darwin-amd64"
      sha256 "4652340113d328ff4dc83083c91ec8d0a2dfa2b2722e09eba98d0052ad123406"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.0/carlos-linux-arm64"
      sha256 "86328e42c09ebf35811fe79cfb7d79ccf321ea3cdf7a95378125a0e43f6d3efe"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.50.0/carlos-linux-amd64"
      sha256 "9827ede9e1a6b5956e44e08ae04ad89a96b3cf99343c8cdc2e30b755b7131989"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.50.0", shell_output("#{bin}/carlos version")
  end
end
