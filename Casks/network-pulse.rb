cask "network-pulse" do
  version "1.18.0"
  sha256 "10ffd02d7cf902897c38930f44b25a8c3876389429cb24a2e92cb0c335d8d075"

  url "https://doccolabs.com/downloads/network-pulse-#{version}.dmg"
  name "Network Pulse"
  desc "Internet speed, Wi-Fi health and local network device monitor"
  homepage "https://doccolabs.com/"

  livecheck do
    url "https://doccolabs.com/downloads/network-pulse-update.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Network Pulse.app"

  zap trash: [
    "~/Library/Application Scripts/com.doccolabs.NetworkPulse-macOS",
    "~/Library/Application Scripts/com.doccolabs.NetworkPulse-macOS.WiFiPulseWidget",
    "~/Library/Containers/com.doccolabs.NetworkPulse-macOS",
    "~/Library/Containers/com.doccolabs.NetworkPulse-macOS.WiFiPulseWidget",
  ]
end
