cask "cookrew" do
  arch arm: "-arm64"

  version "0.8.160"
  sha256 arm:   "55a2b5156ec65353fbb5d8bc906ec723d7206e789a1e17e60533824356c949b0",
         intel: "4ae43f2d9cc76b8d67d1cade1ff43a35eae7d1c7bd0e0e600d314e2fcdd5ee1d"

  url "https://github.com/cookrew/cookrew-app/releases/download/v#{version}/Cookrew-#{version}#{arch}-mac.zip"
  name "Cookrew"
  desc "Canvas where a crew of coding agents works across devices"
  homepage "https://cookrew.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself; brew upgrade leaves it alone unless --greedy.
  auto_updates true
  depends_on macos: :ventura

  app "Cookrew.app"

  # Cookrew has no Developer ID yet, and brew quarantines what it downloads, so
  # Gatekeeper would stop the app ("Apple could not verify..."). The zip's checksum
  # above is what is trusted. postflight, not postflight_steps: the steps DSL runs
  # no command (Homebrew 7), and this is the one way to lift the flag.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Cookrew.app"]
  end

  uninstall quit: "dev.cookrew.app"

  zap trash: [
    "~/Library/Application Support/cookrew",
    "~/Library/Caches/dev.cookrew.app",
    "~/Library/Preferences/dev.cookrew.app.plist",
    "~/Library/Saved Application State/dev.cookrew.app.savedState",
  ]
end
