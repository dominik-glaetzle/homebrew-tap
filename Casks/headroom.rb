cask "headroom" do
  version "1.0.0"
  sha256 "0d9ccc35bab2453c1e3cd840c4f843288673668b032209155cc8b4ec2bbdbf81"

  url "https://github.com/dominik-glaetzle/headroom/releases/download/v#{version}/Headroom.zip"
  name "Headroom"
  desc "Menu bar app showing Claude and Codex usage limits"
  homepage "https://github.com/dominik-glaetzle/headroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Headroom.app"

  # The app is ad-hoc signed, not notarized. Clear the quarantine flag so
  # Gatekeeper doesn't block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Headroom.app"]
  end

  uninstall quit: "io.github.dominik-glaetzle.Headroom"

  zap trash: [
    "~/Library/Preferences/io.github.dominik-glaetzle.Headroom.plist",
  ]
end
