class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.63.1"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.1/carlos-darwin-arm64"
      sha256 "27d8a402cdc6f14025d6b12f0f66995e924ea9d76f054d01aa82433f2d88a50b"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.1/carlos-darwin-amd64"
      sha256 "8d522ca7fa1f5329e110f98daec5addb74e725a5bb7bddf0331e05c1d6373118"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.1/carlos-linux-arm64"
      sha256 "046f6375c7fd8c6e9cb52337cc6743693e3b282acb1fefe11f4af3fd68a4b0a9"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.63.1/carlos-linux-amd64"
      sha256 "969a17a75e8defb4fc209be796589a20efc23306e543d021e2b1a1163431e819"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.63.1", shell_output("#{bin}/carlos version")
  end
end
