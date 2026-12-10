class Rookphase < Formula
  desc "Apache-2.0 Security CLI, Safe-Install supply-chain proxy, MCP 2025-11-25 server, LSP & Linux host agent"
  homepage "https://rookphase.com"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rookphase/rookphase-sdk/releases/download/v0.9.0/rookphase-darwin-arm64"
      sha256 "10de57d1529dc54c7d225a7e735f0d730b8aab5014bc78ad264d4c368146c2f2"
    else
      url "https://github.com/rookphase/rookphase-sdk/releases/download/v0.9.0/rookphase-darwin-amd64"
      sha256 "4859128f346c5427b9070b4223bd1e139b338c8cec06a184dc04efd87e018ba8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rookphase/rookphase-sdk/releases/download/v0.9.0/rookphase-linux-arm64"
      sha256 "c575ef1f40df87f925aac2e77d45c704649d75d8513ed6e6e8636e2dd66ccee6"
    else
      url "https://github.com/rookphase/rookphase-sdk/releases/download/v0.9.0/rookphase-linux-amd64"
      sha256 "51ee124f4f0a039b124e20ddd28ddb52407bd939aa259b435ac1b7eb74564e76"
    end
  end

  def install
    bin.install Dir["rookphase-*"].first => "rookphase"
  end

  test do
    assert_match "rookphase", shell_output("#{bin}/rookphase --help", 0)
  end
end