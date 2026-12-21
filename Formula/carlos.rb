class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.66.1"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.1/carlos-darwin-arm64"
      sha256 "b8eb61cbe0f0585d6e762605eaf3f92a0440e8831c4abea63b73fef3250cfc99"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.1/carlos-darwin-amd64"
      sha256 "f3638e921c503e4a3d76598b3aa2b09aa45114ac28d1bf299bab1f032fcfe303"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.1/carlos-linux-arm64"
      sha256 "edf78bf550ac7f427d5429433859d636332863c09c23ac337900bb151cd20921"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.1/carlos-linux-amd64"
      sha256 "44582ca5eede2ec192040a5ce55927ceeb67082f616783b92811e3d007d7ecd1"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.66.1", shell_output("#{bin}/carlos version")
  end
end
