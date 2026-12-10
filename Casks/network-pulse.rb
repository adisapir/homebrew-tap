cask "network-pulse" do
  version "1.20.0"
  sha256 "8936a361d6d7335e53b7757f0e8b11207502d2a70b9cc7b9870fd960107571aa"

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
