class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.67.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.67.0/carlos-darwin-arm64"
      sha256 "ffde77fd93c4f2f5de9f8398783ae6ff718f9e83db09f18fd67e6a16d8e41f47"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.67.0/carlos-darwin-amd64"
      sha256 "dc1f5baa0dd90be035b1655b808afa8bdcf246ecef7a911bf437a4ca8a1bb44d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.67.0/carlos-linux-arm64"
      sha256 "06b936fa5f14c404ed90e37135685b643e8479f4d2ce7837488c567cb1a32315"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.67.0/carlos-linux-amd64"
      sha256 "8c09458b8bab1bb71898bab68ef20f4c7b417730caaa828ae4abf6e29458e603"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.67.0", shell_output("#{bin}/carlos version")
  end
end
