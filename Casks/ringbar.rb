cask "ringbar" do
  version "1.3.0"
  sha256 "e2502869800b335e67f80ad3ccd0753ffcf5b1bdc66732d93c0a34360f651586"

  url "https://github.com/mustafasahin0/RingBar/releases/download/v#{version}/RingBar-#{version}-universal.dmg"
  name "RingBar"
  desc "Ultra-lightweight native macOS menu bar companion for Android calls and notifications"
  homepage "https://mustafasahin0.github.io/RingBar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "RingBar.app"

  zap trash: "~/Library/Application Support/RingBar"

  caveats <<~EOS
    RingBar is an open-source, ad-hoc signed app (not notarized with Apple).
    On first launch, approve it via System Settings → Privacy & Security → Open Anyway
    (or right-click RingBar.app → Open).
  EOS
end
