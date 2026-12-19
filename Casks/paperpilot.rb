  cask "paperpilot" do
    version "0.12.0"

    if Hardware::CPU.arm?
      url "https://github.com/KrushnaVardhanReddy/PaperPilot/releases/download/v#{version}/PaperPilot_#{version}_aarch64.dmg"
      sha256 "bdce93c24053b2a2dfebecdd6a042377dd98eef4543ac6105fdf10f9045e2c60"
    else
      url "https://github.com/KrushnaVardhanReddy/PaperPilot/releases/download/v#{version}/PaperPilot_#{version}_aarch64.dmg"
      sha256 "bdce93c24053b2a2dfebecdd6a042377dd98eef4543ac6105fdf10f9045e2c60"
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
