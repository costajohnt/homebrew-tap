cask "awakebar" do
  version "1.1.0"
  sha256 "8fce3bf7ab1ac28190a8dc3745dc25f9354e6554da17e7ebaee6c61683fb3428"

  url "https://github.com/costajohnt/awakebar/releases/download/v#{version}/AwakeBar-v#{version}.zip"
  name "AwakeBar"
  desc "Menu bar app that prevents sleep using caffeinate"
  homepage "https://github.com/costajohnt/awakebar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AwakeBar.app"

  # Ad-hoc signed, not notarized, so Gatekeeper refuses a quarantined copy.
  # Same step as AwakeBar's install.sh.
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "AwakeBar.app"], chdir: "."
  end

  zap trash: "~/Library/Preferences/com.costajohnt.AwakeBar.plist"
end
