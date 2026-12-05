cask "ai-kill-switch" do
  version "1.1.1"
  sha256 "863f69f0a5f39277cae7b83a1c1a9ba60c00379b4b46df83d7db4a8e92a4b407"

  url "https://github.com/mchibisov/ai-kill-switch/releases/download/v#{version}/AIKillSwitch-#{version}.zip"
  name "AI Kill Switch"
  desc "Keeps Claude, ChatGPT and Codex off your real IP when the VPN drops"
  homepage "https://github.com/mchibisov/ai-kill-switch"

  auto_updates true
  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "AI Kill Switch.app"

  # Not notarized: drop the quarantine flag so it opens without Open Anyway.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/AI Kill Switch.app"]
  end

  uninstall quit: "local.ai-kill-switch"

  zap trash: [
    "~/Library/Application Support/ai-kill-switch",
    "~/Library/Preferences/local.ai-kill-switch.plist",
  ]

  caveats <<~EOS
    Open AI Kill Switch from the menu bar and press Install Kill Switch….
    To remove the kill switch itself: sudo ks uninstall
  EOS
end
