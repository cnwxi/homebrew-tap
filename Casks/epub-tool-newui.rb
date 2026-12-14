cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.12.14"
  sha256 arm: "fa2de7af318b7fbb999b16b5177a9b50b63c12f79990c2fb9246fdf79afccce5",
         intel: "5b2c3bb2b5348df131232ef066a366d9550710cfe50a0b19182ab9aeeabd7022"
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
