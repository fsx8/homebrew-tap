cask "panobella" do
  version "0.1.0"
  sha256 "a2e51071b7872fba501bfdda79ec483af6336834965348e84b3af81c4d0687b5"

  url "https://github.com/fsx8/panobella/releases/download/v#{version}/panobella-#{version}-macos-arm64.zip"
  name "Panobella"
  desc "Panorama stitcher"
  homepage "https://panobella.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Panobella.app"

  # Not notarized: without this macOS blocks the app. The caveats tell the user.
  # Done before the app is moved, because in /Applications macOS may refuse it.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-drs", "com.apple.quarantine", "{{staged_path}}/Panobella.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.panobella.desktop",
    "~/Library/Caches/com.panobella.desktop",
    "~/Library/Preferences/com.panobella.desktop.plist",
    "~/Library/Saved Application State/com.panobella.desktop.savedState",
    "~/Library/WebKit/com.panobella.desktop",
  ]

  caveats <<~EOS
    Panobella is not notarized: Apple has not checked it. This cask removes the
    com.apple.quarantine mark from the app on every install and upgrade, so
    macOS opens it without its Gatekeeper check. You trust this tap and the
    Panobella release instead.

    If you would rather have macOS ask you, uninstall it and use the .zip from
      https://github.com/fsx8/panobella/releases
    How to check that a download was built from the public source:
      https://github.com/fsx8/homebrew-tap#check-a-download

    An upgrade may warn that the signer changed. The app has no developer
    signature, so every version looks like a new signer.
  EOS
end
