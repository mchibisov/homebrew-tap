cask "agent-awake" do
  version "2.1.0"
  sha256 "5341a16c0c372458f1c13a7bbb6ffc7fd39ab4ef5b740eea98c66ba58431ee7b"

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
