cask "taplatch" do
  version "1.0.0"
  sha256 "3a80de6f83dc58548f613cbfd6d4452342004b4ccb38c86676c9c29ff49ce7d7"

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
