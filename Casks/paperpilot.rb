  cask "paperpilot" do
    version "0.11.0"

    if Hardware::CPU.arm?
      url "https://github.com/KrushnaVardhanReddy/PaperPilot/releases/download/v#{version}/PaperPilot_#{version}_aarch64.dmg"
      sha256 "f38b651a051b1136743584a01b37302f531a94f9c3445e7d556054738aac382e"
    else
      url "https://github.com/KrushnaVardhanReddy/PaperPilot/releases/download/v#{version}/PaperPilot_#{version}_aarch64.dmg"
      sha256 "f38b651a051b1136743584a01b37302f531a94f9c3445e7d556054738aac382e"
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
