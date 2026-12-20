cask "basictimer" do
  version "1.1.0"
  sha256 "0c0d1fe28cf15114499012d0b847742f0e44a2c7a2172e768f4902638b74069e"

  url "https://github.com/mustafasahin0/BasicTimer/releases/download/v#{version}/BasicTimer-#{version}-universal.dmg"
  name "BasicTimer"
  desc "Ultra-minimal, near-zero-resource native macOS menubar countdown timer"
  homepage "https://mustafasahin0.github.io/BasicTimer/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "BasicTimer.app"

  caveats <<~EOS
    BasicTimer is an open-source, ad-hoc signed app (not notarized with Apple).
    If macOS Gatekeeper blocks first launch, install with `--no-quarantine` or run:
      xattr -cr /Applications/BasicTimer.app
  EOS
end
