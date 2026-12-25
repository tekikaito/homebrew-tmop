cask "tmop" do
  version "0.25.2"
  sha256 "3f22ebf782bbef5f743bb46b2e472b6d9885117a2759c0a821eb0aa2f817a335"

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
