class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.52.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.52.0/carlos-darwin-arm64"
      sha256 "10e17285f22c129b5469a099f138c8fe42f60755f865e2d273990e7e61e63058"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.52.0/carlos-darwin-amd64"
      sha256 "a6abebb174ff36514d6585580d07fc3396f0f2daee7f76f1e0f80b9710f2365e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.52.0/carlos-linux-arm64"
      sha256 "75d2762fa6f0729434a0d6a122a18ba53fb623c259d8551a568ac880c3ed7787"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.52.0/carlos-linux-amd64"
      sha256 "f50e52989a9d5cab517d3d88603eafe9355c1408e0634c36da2a52be027c2001"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.52.0", shell_output("#{bin}/carlos version")
  end
end
