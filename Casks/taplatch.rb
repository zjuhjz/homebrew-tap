cask "taplatch" do
  version "1.0.0"
  sha256 "630d702908692e3dd1a3e6affd7af4190693b57a122327639c570d4f45a79513"

  url "https://github.com/zjuhjz/taplatch/releases/download/v#{version}/Taplatch-#{version}-macos.dmg"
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
