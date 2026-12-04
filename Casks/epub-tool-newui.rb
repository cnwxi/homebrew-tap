cask "epub-tool-newui" do
  arch arm: "arm64", intel: "x64"

  version "26.12.3"
  sha256 arm: "407668717bcfdc56718d7fa41342a7cb1e72a70211fd0b978e520d63b1e4499c",
         intel: "ea8800739f7f104194ef578c00dc030e50acdf01f846423e751066bc8a470676"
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
