cask "gateway" do
  version "1.0.6"
  sha256 "d8cbb5e2ab9868033dc3b24716a902644cc83fd53215482aa53dc4b4cae43067"

  url "https://github.com/dmcphearson/gateway/releases/download/v#{version}/Gateway_v#{version}.zip"
  name "Gateway"
  desc "Menu bar app that keeps AWS SSO and IAM role credentials fresh"
  homepage "https://github.com/dmcphearson/gateway"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Gateway.app"

  uninstall quit: "me.mcphearson.aws-cli-gateway"

  zap trash: [
    "~/Library/Application Support/AWS CLI Gateway",
    "~/Library/Application Support/AWS SSO Gateway",
    "~/Library/Preferences/me.mcphearson.aws-cli-gateway.plist",
  ]

  caveats <<~EOS
    Install the `gateway` terminal command from the menu bar:
    Tools & Settings > Install CLI Tools.
  EOS
end
