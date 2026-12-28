class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.74.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.74.0/carlos-darwin-arm64"
      sha256 "330aed8c9338e29c73721a4e978fbd256e4f66315c2e93e77fc8ce341246258a"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.74.0/carlos-darwin-amd64"
      sha256 "b1ba3d5d2c528acc811e65ca03c224c59780f2159d03e2a50fad3c840dfd25a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.74.0/carlos-linux-arm64"
      sha256 "72491fafdab7407bd70417b9868c7dc28b9c1cbebc12e9bdcf69ca19eaba350c"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.74.0/carlos-linux-amd64"
      sha256 "6378acbb47775bc62babf8dc024b536fb89f7137213db3c47218dd2ef30ab236"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.74.0", shell_output("#{bin}/carlos version")
  end
end
