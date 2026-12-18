class Octen < Formula
  desc "Octen CLI — web search, extract, chat, embeddings, and MCP/Skills setup"
  homepage "https://github.com/Octen-Team/octen-cli"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.1/octen-darwin-arm64"
      sha256 "f8ee904b0ef4f4ebe1900189e3fda234bb05bb02d931daf068f5c9c00065c8f5"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.1/octen-darwin-x64"
      sha256 "b600fef2a95f830b198f40cb4282e43fed263d8acd1ee24e7e2b1bfed818f687"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.1/octen-linux-arm64"
      sha256 "42798d95c5ea5281d8f0d2f063d29bd66fdc3e5b65cce2661c38b0b85316fae4"
    end
    on_intel do
      url "https://github.com/Octen-Team/octen-cli/releases/download/v0.17.1/octen-linux-x64"
      sha256 "426ea618a2f1a51d99df1199632aa81a134c9fbd5be8330f806a79d936d53595"
    end
  end

  def install
    bin.install Dir["octen-*"].first => "octen"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/octen --version")
  end
end
