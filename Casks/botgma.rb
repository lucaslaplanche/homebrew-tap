cask "botgma" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "b8eb89a10b5336f35112811a799ce16143df52d987a8149c513035f6764ce46d",
         intel: "b603f0a606fedfc2af5c497cdf6a58ad8fb003ca0b9086f6c36de3e0aa6e318e"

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
