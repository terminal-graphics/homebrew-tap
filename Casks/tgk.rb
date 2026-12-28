cask "tgk" do
  version "0.2.0"
  sha256 "6f3d2fa253b29529174c060bc193767d280039ae42d11a9e31abdc7dedd35d44"

  url "https://github.com/terminal-graphics/tgk/releases/download/v#{version}/tgk-#{version}-macos-arm64.zip"
  name "tgk"
  desc "Images, interactive charts, and web pages in your terminal"
  homepage "https://www.tgk.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "tgk-#{version}-macos-arm64/bin/tg"
  bash_completion "tgk-#{version}-macos-arm64/share/bash-completion/completions/tg"
  zsh_completion "tgk-#{version}-macos-arm64/share/zsh/site-functions/_tg"
  fish_completion "tgk-#{version}-macos-arm64/share/fish/vendor_completions.d/tg.fish"

  # Don't remove all of ~/Library/Caches/tgk: local Ladybird builds live there too.
  zap trash: [
        "/private/var/folders/*/*/C/dev.tgk.ladybird-runtime",
        "~/Library/Caches/tgk/posters",
      ],
      rmdir: "~/Library/Caches/tgk"
end
