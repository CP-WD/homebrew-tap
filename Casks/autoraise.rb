cask "autoraise" do
  version "5.6"
  sha256 "c76a93872be6f594be18b9ba49c1aeab692fd3ff1664974d9acf6b29816c6c1d"

  url "https://github.com/sbmpost/AutoRaise/releases/download/v#{version}/AutoRaise.dmg",
      verified: "github.com/sbmpost/AutoRaise/"
  name "AutoRaise"
  desc "Raises (and focuses) a window when hovering over it with the mouse"
  homepage "https://github.com/sbmpost/AutoRaise"

  # No appcast/livecheck strategy is published other than GitHub releases.
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "AutoRaise.app"

  # AutoRaise reads its settings from this config file when launched as an app.
  zap trash: [
    "~/.config/AutoRaise/config",
    "~/Library/Preferences/com.sbmpost.AutoRaise.plist",
  ]

  caveats <<~EOS
    AutoRaise needs Accessibility permission to work:
      System Settings -> Privacy & Security -> Accessibility -> enable AutoRaise

    The app reads its config from ~/.config/AutoRaise/config.
    See https://github.com/sbmpost/AutoRaise for the available options.
  EOS
end
