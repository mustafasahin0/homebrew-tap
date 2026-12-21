cask "quietbar" do
  version "1.0.1"
  sha256 "b20ec81121e2072af6aa397825c1ea126d4f7992590c3a413ddba73ea4cc1962"

  url "https://github.com/mustafasahin0/QuietBar/releases/download/v#{version}/QuietBar-#{version}-universal.dmg"
  name "QuietBar"
  desc "Ultra-lightweight native macOS menubar room noise & loudness guard (dBA)"
  homepage "https://mustafasahin0.github.io/QuietBar/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "QuietBar.app"

  caveats <<~EOS
    QuietBar is an open-source, ad-hoc signed app (not notarized with Apple).
    On first launch, approve it via System Settings → Privacy & Security → Open Anyway
    (or right-click QuietBar.app → Open), then click Allow Microphone Access in the popover.
  EOS
end
