cask "tmop" do
  version "0.28.0"
  sha256 "dea99aaadba86a0692bd2c56fb1c5d7a1d8868afc7f3a0b23d77bc2036805357"

  url "https://github.com/tekikaito/tmop/releases/download/v#{version}/TMOP-v#{version}-macos-universal.zip"
  name "TMOP"
  desc "Task Manager OverPowered: skinnable system monitor"
  homepage "https://tekikaito.github.io/tmop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "TMOP.app"

  # TMOP is not notarized; like the install command, start it without the "could not verify" prompt.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/TMOP.app"],
        must_succeed: false
  end

  zap trash: "~/Library/Application Support/TMOP"
end
