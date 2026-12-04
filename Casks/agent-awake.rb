cask "agent-awake" do
  version "2.2.0"
  sha256 "fbf59898a996149a8046cbb162268d2b9d0c26ba38da1b32b583214d4a790f4e"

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
