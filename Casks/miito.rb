cask "miito" do
  arch arm: "arm64", intel: "x64"

  version "0.1.48"
  sha256 arm:   "f9651c7eabc00209bae948c1afdc34986af4b2a9e93524eb40f932746d8df4fc",
         intel: "cc298db7ef634011cd14940065c7e703157167292debb54c2775d113a70c111d"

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
