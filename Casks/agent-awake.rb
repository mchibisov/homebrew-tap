cask "agent-awake" do
  version "2.2.2"
  sha256 "2e4c26af16bf61f478ff58833c3a60c8b2840dd30234284f70c3f7bfc3307eed"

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
