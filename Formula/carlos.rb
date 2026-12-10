class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.57.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.0/carlos-darwin-arm64"
      sha256 "512a2bf7dd287c16118789352e2166546b51988647f6051226445f0027511fcb"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.0/carlos-darwin-amd64"
      sha256 "54503f3546f07266357701743cbc780f8e8d437da4575883f974e5739e69d5cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.0/carlos-linux-arm64"
      sha256 "cd61fd6d3c3f9eafce73377f6cf83381c8e2ac9640e5c015711c30a82f36b4b8"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.57.0/carlos-linux-amd64"
      sha256 "a52898f275799918b5e473b1d06990d1f3811fc04768a2bcfd8b60083d39ebda"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.57.0", shell_output("#{bin}/carlos version")
  end
end
