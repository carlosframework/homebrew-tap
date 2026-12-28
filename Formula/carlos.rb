class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.75.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.75.0/carlos-darwin-arm64"
      sha256 "a857b027d753a5a591866af901a3c05bfeb3df8662987e838763adacd2075e0a"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.75.0/carlos-darwin-amd64"
      sha256 "dd81d2481c1d8eb6ebf4b08425e7fa8f4f9cd534bf74b2c38c6727e46165c341"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.75.0/carlos-linux-arm64"
      sha256 "5944dd788569262da61760a0d3b068db5cbe2dd867b6ae08ee12668a1d4fc2a1"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.75.0/carlos-linux-amd64"
      sha256 "2eac85f288b34ce73dc5de97ca0a53564f06b6a26b5299d52512d32522b75329"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.75.0", shell_output("#{bin}/carlos version")
  end
end
