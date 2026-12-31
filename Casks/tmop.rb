cask "tmop" do
  version "0.30.0"
  sha256 "9b5c809a754c4c0eac8e2c325e2303169f0ae1fbea4931a2676949038da34c38"

  url "https://github.com/tekikaito/tmop/releases/download/v#{version}/TMOP-v#{version}-macos-universal.zip"
  name "TMOP"
  desc "Task Manager OverPowered: skinnable system monitor"
  homepage "https://tmop.dev/"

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
