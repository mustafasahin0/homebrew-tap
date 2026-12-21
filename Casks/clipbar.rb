cask "clipbar" do
  version "1.0.1"
  sha256 "9fdbf51f8b8abb20c545ebf484ef2da7ffcfe05eb4daf14acc751a2a11054955"

  url "https://github.com/mustafasahin0/ClipBar/releases/download/v#{version}/ClipBar-#{version}-universal.dmg"
  name "ClipBar"
  desc "Ultra-lightweight native macOS menubar clipboard manager (⇧⌘C)"
  homepage "https://mustafasahin0.github.io/ClipBar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ClipBar.app"

  zap trash: [
    "~/Library/Application Support/ClipBar",
    "~/Library/Preferences/com.local.ClipBar.plist",
  ]

  caveats <<~EOS
    ClipBar is an open-source, ad-hoc signed app (not notarized with Apple).
    On first launch, approve it via System Settings → Privacy & Security → Open Anyway
    (or right-click ClipBar.app → Open).
    If switching from Maccy, quit Maccy (or rebind its shortcut) so ⇧⌘C routes to ClipBar.
  EOS
end
