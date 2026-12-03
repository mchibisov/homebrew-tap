cask "agent-awake" do
  version "2.1.1"
  sha256 "466bee2b253d689425f39d9087d83796165aee75473f99ade367bff0bbef424a"

  url "https://github.com/mchibisov/agent-awake/releases/download/v#{version}/AgentAwake-#{version}.zip"
  name "Agent Awake"
  desc "Keeps a MacBook awake with the lid closed while an AI coding agent works"
  homepage "https://agent-awake.vercel.app"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "AgentAwake.app"

  # Not notarized: drop the quarantine flag so it opens without Open Anyway.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/AgentAwake.app"]
  end

  zap trash: [
    "~/Library/Application Support/agent-awake",
  ]
end
