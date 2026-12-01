cask "botgma" do
  version "0.8.0"
  sha256 "691ba27c3f82f9aadd920fa5f9904a06164f6266236fe3f8af26e8e3996681c1"

  url "https://github.com/lucaslaplanche/homebrew-tap/releases/download/botgma-v#{version}/Botgma_#{version}_aarch64.dmg"
  name "Botgma"
  desc "Local Figma-like design tool driven by AI agents through MCP"
  homepage "https://github.com/lucaslaplanche/homebrew-tap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Botgma.app"
  binary "#{appdir}/Botgma.app/Contents/MacOS/botgma"

  # Signed ad hoc (no Apple Developer account): without this, Gatekeeper blocks the app.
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
