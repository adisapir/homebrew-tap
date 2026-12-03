cask "network-pulse" do
  version "1.19.0"
  sha256 "314c631fc2d7cfa6c9a2c78e95986ac8effde95b215250a1811373317b38ddc7"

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
