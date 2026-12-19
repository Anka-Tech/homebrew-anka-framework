cask "anka" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0-rc.7"
  sha256 arm:   "4d69047018023e6f532a7716b13a1b1b6fdd55795b4fe475d056e126ef945bc7",
         intel: "61c86277d49a52e98a0f9339320ff1bbacc8b593d6b9962c093e40865824e670"

  url "https://cli.ankatech.com.br/installer/#{version}/anka-setup_darwin_#{arch}"
  name "Anka"
  desc "Installer for the Anka framework"
  homepage "https://github.com/Anka-Tech/homebrew-anka-framework"

  livecheck do
    url "https://cli.ankatech.com.br/v1/bootstrap/darwin/#{arch}?channel=ensaio"
    regex(%r{installer/([^/"]+)/}i)
  end

  binary "anka-setup_darwin_#{arch}", target: "anka-setup"
end
