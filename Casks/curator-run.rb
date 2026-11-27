cask "curator-run" do
  version "0.8.0"

  on_macos do
    on_arm do
      sha256 "6a2498b9f8585bc756494f4223b9630af82c613500d43d49151fd03330a42308"
      url "https://github.com/relux-works/curator-agent-launcher/releases/download/v#{version}/curator-run_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "4375a8ebedaae3641d7e74c584e986bbc16e3b7995125584ee20c2fc1265ae4f"
      url "https://github.com/relux-works/curator-agent-launcher/releases/download/v#{version}/curator-run_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "8aac8b8ce32e5b41b3cbc100caf4b6498e8af9c7cc88eb2ce9400c7dabac13be"
      url "https://github.com/relux-works/curator-agent-launcher/releases/download/v#{version}/curator-run_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "2d30dbc8a4c430ef808fd9658536ec502e8e1b5326472208fb46fd9ee89e7743"
      url "https://github.com/relux-works/curator-agent-launcher/releases/download/v#{version}/curator-run_#{version}_linux_amd64.tar.gz"
    end
  end

  name "curator-run"
  desc "Interactive agent launcher for Curator"
  homepage "https://github.com/relux-works/curator-agent-launcher"

  binary "curator-run"

  # No zap stanza required
end
