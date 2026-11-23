cask "miito" do
  arch arm: "arm64", intel: "x64"

  version "0.1.44"
  sha256 arm:   "22e9a147e77a43cfbbb1de95c8f12d5cefaff09f0506c2eac5f69d563a868ed3",
         intel: "e03179b573dd0585893d0d9813766d02568231231e056857a48de8c9e839cac2"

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
