cask "radius" do
  arch arm: "arm64", intel: "x64"

  version :latest
  sha256 :no_check

  url "https://radiusbrowser.com/download/latest/darwin/#{arch}"
  name "Radius"
  desc "macOS browser built for coding agents"
  homepage "https://radiusbrowser.com/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Radius.app"
  binary "#{appdir}/Radius.app/Contents/Resources/cli/radius"

  zap trash: [
    "~/.radius",
    "~/Library/Application Support/Radius",
    "~/Library/Caches/com.inspector.radiusbrowser",
    "~/Library/Preferences/com.inspector.radiusbrowser.plist",
    "~/Library/Saved Application State/com.inspector.radiusbrowser.savedState",
  ]
end
