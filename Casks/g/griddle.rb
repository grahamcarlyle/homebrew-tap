cask "griddle" do
  version "70"
  sha256 "20d78949cc7d8796ac5f4c0d6b1889456f205bf0fe1d914b1c67fcb274602d62"

  url "https://github.com/grahamcarlyle/griddle/releases/download/v#{version}/Griddle.zip"
  name "Griddle"
  desc "Keyboard-driven window tiling utility inspired by GNOME Tactile"
  homepage "https://github.com/grahamcarlyle/griddle"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^v?(\d+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app ".build/Griddle.app", target: "Griddle.app"

  # The release is signed but not notarized, so strip the quarantine xattr to
  # match what the bundled install.sh does. Without this, Gatekeeper blocks
  # first launch with an "unverified developer" error.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Griddle.app"]
  end

  uninstall quit: "com.grahamcarlyle.griddle"

  zap trash: [
    "~/.config/griddle",
    "~/Library/Preferences/com.grahamcarlyle.griddle.plist",
  ]
end
