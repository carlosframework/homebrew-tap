class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.73.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.73.0/carlos-darwin-arm64"
      sha256 "c552f0996ec99583b0b4399e1f43f97e2ca0c6ff659a432e637ae01464b59f5e"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.73.0/carlos-darwin-amd64"
      sha256 "9a1a0b3e03806462c16f5785b6e19b1ca48e93accf7f839d49c7dd6934e232f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.73.0/carlos-linux-arm64"
      sha256 "a3cae904eea4a3e1392aa27febe72d549e0eec43898f5c22bc975a447195827c"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.73.0/carlos-linux-amd64"
      sha256 "6d147f47af8741cd5029a6b8c935c12121f2f584beb0eef57cf66d2698199bae"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.73.0", shell_output("#{bin}/carlos version")
  end
end
