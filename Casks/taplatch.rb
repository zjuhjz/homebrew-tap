cask "taplatch" do
  version "1.0.0"
  sha256 "4d0fd07b75a3bce168883a25b766daa58f2c6d6a1650857e35795587a035dee8"

  url "https://github.com/zjuhjz/taplatch/releases/download/v#{version}/Taplatch-#{version}-macos.dmg",
      verified: "github.com/zjuhjz/taplatch/"
  name "Taplatch"
  desc "Live status monitor and official remote approvals for AI coding agents"
  homepage "https://taplatch.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :sonoma

  app "Taplatch.app"
  binary "#{appdir}/Taplatch.app/Contents/MacOS/agentindicator-hook"

  uninstall launchctl: "com.karl.agentindicator",
            quit:      "com.karl.agentindicator.mac"

  zap trash: [
    "~/.config/agentindicator",
    "~/.local/state/agentindicator",
    "~/Library/LaunchAgents/com.karl.agentindicator.plist",
    "~/Library/Logs/AgentIndicator",
    "~/Library/Preferences/com.karl.agentindicator.mac.plist",
  ]
end
