class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.70.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.70.0/carlos-darwin-arm64"
      sha256 "b78e4d8d12262314c73ff387d9bf22f2e8378d52623e6ca1a5615c9e2d0e08be"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.70.0/carlos-darwin-amd64"
      sha256 "d5442fd84a91b86d80581818200aaf19f5b0c01185f858a3fd444e87fce50701"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.70.0/carlos-linux-arm64"
      sha256 "678bd094215208d64b603121bf38db636fcde901b010e3b2f54a0264e1cbea99"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.70.0/carlos-linux-amd64"
      sha256 "ad87672b659604ce283303d4d4776cd927bfb93c4be56eb718fa7f3065425511"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.70.0", shell_output("#{bin}/carlos version")
  end
end
