cask "miito" do
  arch arm: "arm64", intel: "x64"

  version "0.1.45"
  sha256 arm:   "194a2e1502865d2de2112d682874089f2cf071a66570f06938f64539c5d85b42",
         intel: "1d6a1937d682684c62c88b46ef97354d1bfda1068390e02524ca4580c06dbb12"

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
