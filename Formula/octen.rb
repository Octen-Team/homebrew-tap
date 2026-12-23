class Octen < Formula
  desc "Octen CLI — web search, extract, chat, embeddings, and MCP/Skills setup"
  homepage "https://github.com/Octen-Team/octen-cli"
  version "0.17.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.2/octen-darwin-arm64"
      sha256 "c68350bc6c30da29e3ace464dadd738e6bedc85a8dcb5da6fff08760a8f3ae4a"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.2/octen-darwin-x64"
      sha256 "49eb0b82f414d4b14858ff34be46ca8829980dd113a33f197aab9fa223fc729e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.2/octen-linux-arm64"
      sha256 "6702e6df7da9ce36fa91e3524fe2a6ba08204bdcaf6d08315ab7c4a7f3a45fea"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.2/octen-linux-x64"
      sha256 "09c8639025598ccdbc3ad13df4d04d46dd2315afe8d6822d3b022b5c9242f9bf"
    end
  end

  def install
    bin.install Dir["octen-*"].first => "octen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octen --version")
  end
end
