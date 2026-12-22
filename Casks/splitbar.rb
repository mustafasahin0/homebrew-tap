cask "splitbar" do
  version "1.0.0"
  sha256 "1ca24249b8398cbde83670ffca9709d792bf51117d31fcd322fed2b792d3fc4f"

  url "https://github.com/mustafasahin0/SplitBar/releases/download/v#{version}/SplitBar-#{version}-universal.dmg"
  name "SplitBar"
  desc "Ultra-lightweight native macOS menu bar Chrome-style split-window manager (⌃⌥Space)"
  homepage "https://mustafasahin0.github.io/SplitBar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "SplitBar.app"

  zap trash: [
    "~/Library/Application Support/SplitBar",
    "~/Library/Preferences/com.local.SplitBar.plist",
  ]

  caveats <<~EOS
    SplitBar is an open-source, ad-hoc signed app (not notarized with Apple).
    On first launch, approve it via System Settings → Privacy & Security → Open Anyway
    (or right-click SplitBar.app → Open), then grant Accessibility permission when prompted
    so SplitBar can arrange and resize windows (Screen Recording is never required).
  EOS
end
