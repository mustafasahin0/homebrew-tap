cask "basictimer" do
  version "1.4.0"
  sha256 "7484fea29a472e50b586d5e45ea627558f2c8954e708835bde0827bee9b7c2a9"

  url "https://github.com/mustafasahin0/BasicTimer/releases/download/v#{version}/BasicTimer-#{version}-universal.dmg"
  name "BasicTimer"
  desc "Ultra-minimal, near-zero-resource native macOS menubar countdown timer"
  homepage "https://mustafasahin0.github.io/BasicTimer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "BasicTimer.app"

  caveats <<~EOS
    BasicTimer is an open-source, ad-hoc signed app (not notarized with Apple).
    On first launch, approve it via System Settings → Privacy & Security → Open Anyway
    (or right-click BasicTimer.app → Open).
  EOS
end
