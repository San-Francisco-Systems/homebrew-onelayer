class Onelayer < Formula
  desc "Command-line client and MCP server for OneLayer"
  homepage "https://github.com/San-Francisco-Systems/homebrew-onelayer"
  url "https://github.com/San-Francisco-Systems/homebrew-onelayer/releases/download/v0.1.1/onelayer", using: :nounzip
  sha256 "8c13b6b7cbe0481fc494cd6900f2e3717cfbc1ffc40ae110d5f9235382e0c7db"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "onelayer"
  end

  def caveats
    <<~EOS
      For your first sign-in, get the server address from your team.
      In OneLayer, open Settings → Connect OneLayer and copy the login command.
    EOS
  end

  test do
    assert_equal "onelayer 0.1.1 (e0bf004)", shell_output("#{bin}/onelayer --version").strip
    assert_match "--key-stdin", shell_output("#{bin}/onelayer login --help")
    assert_match "onelayer mcp", shell_output("#{bin}/onelayer mcp --help")
  end
end
