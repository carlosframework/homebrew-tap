class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.60.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.60.0/carlos-darwin-arm64"
      sha256 "fd009c1988e824693a034ebc4eea50a5216c6b1f20b47230f8f0ab466dbb2f5b"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.60.0/carlos-darwin-amd64"
      sha256 "8b9c9d910c6a995cab756185957c1d77f16245da00b972736bdf988ff14c6dcd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.60.0/carlos-linux-arm64"
      sha256 "e8fcb6afd70a7618dec4028f091dd5bb63c69fce46e198cd46e141f987fc25df"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.60.0/carlos-linux-amd64"
      sha256 "bec32832d6896fccfd974bda64ea8b9e0ad6994c3e2520280ed4d14f4b5a9414"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.60.0", shell_output("#{bin}/carlos version")
  end
end
