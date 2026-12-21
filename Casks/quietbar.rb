cask "quietbar" do
  version "1.0.3"
  sha256 "d8e66625532f0c4d328d8f2e8aeb1e315e2279a921889970b656a39499630b6c"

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
