class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.66.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.0/carlos-darwin-arm64"
      sha256 "c05e26683b75c941e2184d6bb50052ff2190ffe39b8027739bf56431ec0d0c85"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.0/carlos-darwin-amd64"
      sha256 "b1216d58e397d7418c2b9f5171563dd5f679584740970d564823efd4a4f2a5a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.0/carlos-linux-arm64"
      sha256 "bb2fef9d59ab9a3061df659bd86b5b534562e0dd89fd03829c05fad7cc1206d5"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.0/carlos-linux-amd64"
      sha256 "dd24e4de40cc3e6ac4327951c3c8456d07fe8c6fc3f58c9b6c9967df28402c5a"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.66.0", shell_output("#{bin}/carlos version")
  end
end
