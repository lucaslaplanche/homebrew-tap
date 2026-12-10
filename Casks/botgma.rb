cask "botgma" do
  version "0.20.0"
  sha256 "27ddc9828e0ebd216ad4d2fdd9499bd73b9f91160e473507130be91c1b4be338"

  url "https://github.com/lucaslaplanche/homebrew-tap/releases/download/botgma-v#{version}/Botgma_#{version}_aarch64.dmg"
  name "Botgma"
  desc "Local Figma-like design tool driven by AI agents through MCP"
  homepage "https://github.com/lucaslaplanche/homebrew-tap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Botgma.app"
  binary "#{appdir}/Botgma.app/Contents/MacOS/botgma"

  # Not notarized (no Apple Developer account): without this, Gatekeeper blocks the app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Botgma.app"]
  end

  zap trash: [
    "~/.botgma",
    "~/Library/Application Support/io.github.lucaslaplanche.botgma",
    "~/Library/Caches/io.github.lucaslaplanche.botgma",
    "~/Library/WebKit/io.github.lucaslaplanche.botgma",
  ]

  caveats <<~EOS
    Connect your agent (Claude Code, Codex, Cursor…) to Botgma's MCP server (stdio):
      botgma mcp
  EOS
end
