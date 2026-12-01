class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.44.2"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.2/carlos-darwin-arm64"
      sha256 "27a498d7ad335ff11335eac9ff8c80508e9ff356b7301c02049350369afc0978"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.2/carlos-darwin-amd64"
      sha256 "2ef44ae868c2735d7df6af7ef3b4ab958c66078d59491f08a3a1e503309fd0b5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.2/carlos-linux-arm64"
      sha256 "53d2de652b4ef472cbc864b89bfe1bbef9c7ad5fabef444c0c1f9fbec6fd3bd3"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.2/carlos-linux-amd64"
      sha256 "95403b7282999398da45c28eab38233c9b898d5330e2a105c4ef2ab1e704e6d1"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.44.2", shell_output("#{bin}/carlos version")
  end
end
