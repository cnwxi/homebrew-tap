cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.12.15"
  sha256 arm: "0917cb8be2b5333e8f6efc3cebeb6881c28f93c7f6460f0519c977190f0352a1",
         intel: "e41da0906bc227eff83561e36afc5328b1fd46a8da18721d741e1d365fd594d0"
  url "https://github.com/cnwxi/epub_tool_rust/releases/download/v#{version}/Epub.Tool.NewUI_#{version}_macos_#{arch}_small.dmg"
  name "Epub Tool NewUI"
  desc "EPUB 批量处理桌面工具"
  homepage "https://github.com/cnwxi/epub_tool_rust"

  app "Epub Tool NewUI.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Epub Tool NewUI.app"]
  end
end
