# Written by the QNotch release workflow after each stable Mac release:
# https://github.com/Somafet/qnotch/blob/main/scripts/macos/homebrew-cask.mjs
cask "qnotch" do
  version "0.11.0"
  sha256 "eb37169adeb692953ef7b04b48488ceab2a8b64c867cfe421f34bd5d41eb0da1"

  url "https://github.com/Somafet/qnotch/releases/download/macos-v#{version}/QNotch-macos-arm64.dmg"
  name "QNotch"
  desc "Notch for music, system stats, files, clipboard history and coding agents"
  homepage "https://qnot.ch/"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "QNotch.app"

  uninstall quit: "dev.qnotch.mac"

  zap trash: [
    "~/Library/Application Support/QNotch.Mac",
    "~/Library/Caches/dev.qnotch.mac",
    "~/Library/HTTPStorages/dev.qnotch.mac",
    "~/Library/Preferences/dev.qnotch.mac.plist",
    "~/Library/Saved Application State/dev.qnotch.mac.savedState",
  ]
end
