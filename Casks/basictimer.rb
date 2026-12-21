cask "basictimer" do
  version "1.5.0"
  sha256 "203f26f80414523a0c8f976a55ec05d34323a628972626f614d58eb052d69039"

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
