cask "paperpilot" do
  version "0.10.0"

  if Hardware::CPU.arm?
    url "https://github.com/KrushnaVardhanReddy/PaperPilot/releases/download/v#{version}/PaperPilot_#{version}_aarch64.dmg"
    sha256 "535c7d4fe22526bcccc7555842b5c61285dc9b574ae38f95524d5d471415af2f"
  else
    url "https://github.com/KrushnaVardhanReddy/PaperPilot/releases/download/v#{version}/PaperPilot_#{version}_aarch64.dmg"
    sha256 "535c7d4fe22526bcccc7555842b5c61285dc9b574ae38f95524d5d471415af2f"
  end

  name "PaperPilot"
  desc "Local-first, privacy-focused open source PDF studio and document manipulation toolkit"
  homepage "https://usepaperpilot.com"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "PaperPilot.app"

  zap trash: [
    "~/Library/Application Support/com.usepaperpilot.desktop",
    "~/Library/Caches/com.usepaperpilot.desktop",
    "~/Library/Preferences/com.usepaperpilot.desktop.plist",
    "~/Library/Saved Application State/com.usepaperpilot.desktop.savedState",
  ]
end
