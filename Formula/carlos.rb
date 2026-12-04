class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.46.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.46.0/carlos-darwin-arm64"
      sha256 "bb12603acc89c162ec48bf2759d715ba272a0d209c8458222519eacf0084ddc2"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.46.0/carlos-darwin-amd64"
      sha256 "2742aa992605210b3da5d0cb5bf0a3d1c22ab534a7a6dd9a5d54c7b290b7e3c2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.46.0/carlos-linux-arm64"
      sha256 "9b31c6394af0704076c4086f23ca1be047a681aa6b16ffcfa8b1dbd80978fd99"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.46.0/carlos-linux-amd64"
      sha256 "e00f99398b4d60b6230ee82235b96ba545074d799510ef4832897b0d98251351"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.46.0", shell_output("#{bin}/carlos version")
  end
end
