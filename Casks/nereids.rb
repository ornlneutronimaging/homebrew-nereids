# Canonical cask — version and sha256 are updated automatically by CI
# (publish.yml update-homebrew job) on each release.
cask "nereids" do
  version "0.3.1"
  sha256 "701217fae38e825c513c0c1ff6773d740cf56179a290461448871d3fa5ea0d40"

  url "https://github.com/ornlneutronimaging/NEREIDS/releases/download/v#{version}/nereids-#{version}-macos-arm64.dmg"
  name "NEREIDS"
  desc "Neutron resonance imaging desktop application"
  homepage "https://github.com/ornlneutronimaging/NEREIDS"

  depends_on macos: :big_sur
  depends_on arch: :arm64

  app "NEREIDS.app"

  # The app is not code-signed, so strip the quarantine attribute that would
  # otherwise make Gatekeeper report it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/NEREIDS.app"]
  end

  zap trash: [
    "~/Library/Preferences/gov.ornl.nereids.plist",
    "~/Library/Saved Application State/gov.ornl.nereids.savedState",
  ]
end
