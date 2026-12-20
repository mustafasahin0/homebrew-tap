cask "basictimer" do
  version "1.2.0"
  sha256 "4c8ea0143b0306af2862e9c16f79b15216187d5ccf1ce7cde42e1b2283fc5b3d"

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
