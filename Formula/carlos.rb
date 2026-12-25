class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.71.1"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.1/carlos-darwin-arm64"
      sha256 "ce03108f6bf348448f850d73136c7affe5e1154121a3410d0405ede34bbeae80"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.1/carlos-darwin-amd64"
      sha256 "21b66f1c300fd60dc2d515a92406cd4a30a1619582709c607b9d8826ee19a871"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.1/carlos-linux-arm64"
      sha256 "6617bf7fc1496ef2b35eac1965ba454da2aae3985353125e336d2e9ca01d62be"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.71.1/carlos-linux-amd64"
      sha256 "65045d1f2be7efaab54b8bf2f9e3275ccbc115cceaf1f4767fb67c232c96d3e2"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.71.1", shell_output("#{bin}/carlos version")
  end
end
