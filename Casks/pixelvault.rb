cask "pixelvault" do
  version "0.3.3"
  sha256 "a2a43b65226e500e17023cfd81632621a346f36af664186294436e913022d934"

  url "https://github.com/pixelvault-dev/desktop/releases/download/v#{version}/PixelVault_#{version}_universal.dmg",
      verified: "github.com/pixelvault-dev/desktop/"
  name "PixelVault"
  desc "Copy an image, paste a hosted URL — for cloud coding agents"
  homepage "https://pixelvault.dev/desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "PixelVault.app"

  zap trash: [
    "~/Library/Application Support/com.facundofarias.pixelvault-desktop",
    "~/Library/Caches/com.facundofarias.pixelvault-desktop",
    "~/Library/HTTPStorages/com.facundofarias.pixelvault-desktop",
    "~/Library/Preferences/com.facundofarias.pixelvault-desktop.plist",
    "~/Library/Saved Application State/com.facundofarias.pixelvault-desktop.savedState",
  ]

  caveats <<~EOS
    PixelVault is not yet notarized by Apple. On first launch, right-click
    PixelVault in /Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "/Applications/PixelVault.app"
  EOS
end
