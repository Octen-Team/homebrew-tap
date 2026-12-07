class Octen < Formula
  desc "Octen CLI — web search, extract, chat, embeddings, and MCP/Skills setup"
  homepage "https://github.com/Octen-Team/octen-cli"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.16.0/octen-darwin-arm64"
      sha256 "9afe8d51987455ad3bdf21fd706891068d41741686149f1986443f515669c34d"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.16.0/octen-darwin-x64"
      sha256 "30662ffe3a98d886358723b3f01f33f5a2c199bb3f743ca33cfc310fcf08aa4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.16.0/octen-linux-arm64"
      sha256 "15e1d731140b00afee868a60cd510ba06cd04a7bbbb259e425538e94e7590f00"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.16.0/octen-linux-x64"
      sha256 "200dc1dc89f432d26f2a7d8c21af429531079e9fcebd920b3b841dfbd4dce9a3"
    end
  end

  def install
    bin.install Dir["octen-*"].first => "octen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octen --version")
  end
end
