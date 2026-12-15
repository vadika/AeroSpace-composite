cask "aerospace-composite" do
  version "0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461"
  sha256 "30dfbbe57909546bbf1c6bb7f88ba0a7e070b2ce9a96ee471649a9fad6d962a5"

  url "https://github.com/vadika/AeroSpace-composite/releases/download/aerospace-testing-3264f3a2411a/AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461.zip"
  name "AeroSpace"
  desc "Composite test build of AeroSpace"
  homepage "https://github.com/nikitabobko/AeroSpace"
  conflicts_with cask: ["aerospace", "aerospace-dev"]

  depends_on macos: :ventura

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-d", "com.apple.quarantine", "{{staged_path}}/AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461/bin/aerospace"],
        must_succeed: false
    run "/usr/bin/xattr",
        args: ["-d", "com.apple.quarantine", "{{appdir}}/AeroSpace.app"],
        must_succeed: false
  end

  app "AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461/AeroSpace.app"
  binary "AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461/bin/aerospace"

  binary "AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461/shell-completion/zsh/_aerospace",
      target: "#{HOMEBREW_PREFIX}/share/zsh/site-functions/_aerospace"
  binary "AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461/shell-completion/bash/aerospace",
      target: "#{HOMEBREW_PREFIX}/etc/bash_completion.d/aerospace"
  binary "AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461/shell-completion/fish/aerospace.fish",
      target: "#{HOMEBREW_PREFIX}/share/fish/vendor_completions.d/aerospace.fish"

  Dir["#{staged_path}/AeroSpace-v0.0.0-SNAPSHOT.3264f3a2411a+PR2057+PR2062+PR2461/manpage/*"].each { |man| manpage man }
end
