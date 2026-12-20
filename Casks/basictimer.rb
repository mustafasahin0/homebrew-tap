cask "basictimer" do
  version "1.3.0"
  sha256 "2a1aaa0c0afdca92676b123e214a45c6a6301c9e401d0cc38a141c2192b09a4a"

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
