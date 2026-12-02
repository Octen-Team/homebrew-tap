class Octen < Formula
  desc "Octen CLI — web search, extract, chat, embeddings, and MCP/Skills setup"
  homepage "https://github.com/Octen-Team/octen-cli"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.15.0/octen-darwin-arm64"
      sha256 "bd3304f499643a59d6cd8dccefa6fb661e8ea990d5ba66505b2a5f96527fb082"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.15.0/octen-darwin-x64"
      sha256 "7d6daee909082acad524037dabc8a068ea9e91c6d631484d0002ba59b7137f06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.15.0/octen-linux-arm64"
      sha256 "222922e44602438a0dcfb22cb3dbc34685a84c6adb83851ab517ae98eef254cc"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.15.0/octen-linux-x64"
      sha256 "8f6d2c243ef71e59b7601a6eac3c5ce99168ef3230c272a3fa758c05d47fa84b"
    end
  end

  def install
    bin.install Dir["octen-*"].first => "octen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octen --version")
  end
end
