class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.61.1"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.1/carlos-darwin-arm64"
      sha256 "15a7ca393db7e8e80a1c1dd5622b19211c02f476ebb15f069de7ee87e653d059"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.1/carlos-darwin-amd64"
      sha256 "773fddf3bc725a13562d694c6dbc651db10cfbb775c70202d73928cf985141ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.1/carlos-linux-arm64"
      sha256 "8ae145d2d79b35d955aa6135d651c58c60a7551d889d1393d2af773cf0702ccf"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.1/carlos-linux-amd64"
      sha256 "b5411f1a014c50a77b01cc0e64f68cfcef2636ae24dbec9aae7cc5262241a9f1"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.61.1", shell_output("#{bin}/carlos version")
  end
end
