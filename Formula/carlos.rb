class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.65.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.65.0/carlos-darwin-arm64"
      sha256 "ea089c709dc8d89271669ed640022eb2e0766d62923bbf77f0f7625ca3c6fad6"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.65.0/carlos-darwin-amd64"
      sha256 "d539af9da2915be9b2fb9b3e3be8ac4ca8cef49debf96f060a1ffccc1f843596"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.65.0/carlos-linux-arm64"
      sha256 "124474e6da138ca9ca31da92aef77a7835e3d0f490fb370161631429c57defb8"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.65.0/carlos-linux-amd64"
      sha256 "8c3e1649c21e618bf7c18fdfd8b085f5019af51a423c923dc985bd84d5592f4f"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.65.0", shell_output("#{bin}/carlos version")
  end
end
