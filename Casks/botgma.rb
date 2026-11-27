cask "botgma" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "f466c3ee08f735e1f8db5266f9b64290ac8fd1b951541388f84497645e0cd090",
         intel: "fdd358dc77e91bb3668424144ded2a2786fecd3fa6d654a285a910de9b4386cb"

  url "https://github.com/lucaslaplanche/homebrew-tap/releases/download/botgma-v#{version}/Botgma_#{version}_#{arch}.dmg"
  name "Botgma"
  desc "Local Figma-like design tool driven by AI agents through MCP"
  homepage "https://github.com/lucaslaplanche/homebrew-tap"

  auto_updates true
  depends_on :macos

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
