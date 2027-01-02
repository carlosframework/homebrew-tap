class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.80.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.80.0/carlos-darwin-arm64"
      sha256 "8bd90b732b76617c84ad7f73fc1ccca996883e4dcb64105eb9c1e4cc27d969a0"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.80.0/carlos-darwin-amd64"
      sha256 "689cec9ef44d7809e8da98013a93d3f3dd10cf338796641654eadb615278590e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.80.0/carlos-linux-arm64"
      sha256 "6cf71ecd2e64132cc578b907485de13b0e4068392d30f0556af14a801feeaf02"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.80.0/carlos-linux-amd64"
      sha256 "015b83eeb477be0e138170b2804b646c662b196a94c13c38aca2701da2d60bf4"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.80.0", shell_output("#{bin}/carlos version")
  end
end
