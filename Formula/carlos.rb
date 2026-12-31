class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.77.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.77.0/carlos-darwin-arm64"
      sha256 "0bccd4200c72ddeee9018bee0ac391542fe170dde260cc1d02cd44a33bd9fde5"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.77.0/carlos-darwin-amd64"
      sha256 "9164a5e85540628a15fe56ba654ba654ac8bda457bb8e466c0e44932e12bed05"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.77.0/carlos-linux-arm64"
      sha256 "daf2c4ff5e7f0cfaf5516024e37a34576019f7cc7749fe7a2ba3ab5fa063bf71"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.77.0/carlos-linux-amd64"
      sha256 "26882b9028eac3c7258eeef8ce88f8430b8caf14ca566d7fb3e3b6f0b5627e4f"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.77.0", shell_output("#{bin}/carlos version")
  end
end
