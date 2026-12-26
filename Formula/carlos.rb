class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.72.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.72.0/carlos-darwin-arm64"
      sha256 "51e3276c1f0f78d55f5950ad255370bec26a98cbb11622d4c458823e3b343b50"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.72.0/carlos-darwin-amd64"
      sha256 "f0c0f8e3e959d9eb824709b2b5d0ceba388715db1570259397c603f3d4d7ad5e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.72.0/carlos-linux-arm64"
      sha256 "51b949ade4228ad6262223554072f9298edd0b4060aa305ac6d06fc62bea8ad0"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.72.0/carlos-linux-amd64"
      sha256 "7837e133f593c17a6eb7c4d5b72e198ccaeca835d1bc085687ee986995cb5054"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.72.0", shell_output("#{bin}/carlos version")
  end
end
