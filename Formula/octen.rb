class Octen < Formula
  desc "Octen CLI — web search, extract, chat, embeddings, and MCP/Skills setup"
  homepage "https://github.com/Octen-Team/octen-cli"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.0/octen-darwin-arm64"
      sha256 "e6e0ef2a5ddf6ce5a5763cd8be435168f8cbc7958254fff954e057b81a1cd54a"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.0/octen-darwin-x64"
      sha256 "37601d11bdf5276414eff9d1236211159049714f2e6c43203bc4eead571427e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.0/octen-linux-arm64"
      sha256 "7c1450a4b73a8abe6c09899f4cdcdeed4e13614e29f5ffacc5f8aae7f3be11bc"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.0/octen-linux-x64"
      sha256 "7eab4d6aa2f131dbca3ab4712e139e2b785324f5bcb21a2e64c2cf032b84ec20"
    end
  end

  def install
    bin.install Dir["octen-*"].first => "octen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octen --version")
  end
end
