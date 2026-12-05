cask "miito" do
  arch arm: "arm64", intel: "x64"

  version "0.1.46"
  sha256 arm:   "0d101c6753a618a7288155f8bd71c0bda04b72c7d0b9260439001504d4e4d8ac",
         intel: "af6dacb159674353c6c83b620db2df3e642b52cf8b7bf0b09c55a26a3d8bce4f"

  url "https://github.com/CypressAI/miito-releases/releases/download/v#{version}/Miito-#{version}-#{arch}.dmg",
      verified: "github.com/CypressAI/miito-releases/"
  name "Miito"
  desc "Terminals, a browser, and coding agents in one window"
  homepage "https://cypressai.co/desktop"

  # The app targets Sonoma APIs.
  depends_on macos: :sonoma

  auto_updates true

  app "Miito.app"

  # The app keeps its profile under the bundle id's usual places plus a shared
  # dotfile directory for the control-API token and loaded extensions.
  zap trash: [
    "~/Library/Application Support/miito-desktop",
    "~/Library/Preferences/co.cypressai.miito.plist",
    "~/Library/Saved Application State/co.cypressai.miito.savedState",
  ]
end
