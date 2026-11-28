cask "headroom" do
  version "1.1.0"
  sha256 "281521ebbe11a4a4a42996a6bd79702313d988eca4072eb254248f3f1eb1c823"

  url "https://github.com/dominik-glaetzle/headroom/releases/download/v#{version}/Headroom.zip"
  name "Headroom"
  desc "Menu bar app showing Claude, Codex and Antigravity usage limits"
  homepage "https://github.com/dominik-glaetzle/headroom"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Headroom.app"

  # The app is ad-hoc signed, not notarized. Clear the quarantine flag so
  # Gatekeeper doesn't block the first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Headroom.app"]
  end

  uninstall quit: "io.github.dominik-glaetzle.Headroom"

  zap trash: "~/Library/Preferences/io.github.dominik-glaetzle.Headroom.plist"
end
