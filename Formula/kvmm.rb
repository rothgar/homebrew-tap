# typed: false
# frozen_string_literal: true

class Kvmm < Formula
  desc "KVM Manager - manage multiple HTTP KVM devices from CLI or web UI"
  homepage "https://tangled.org/justingarrison.com/kvmm"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://tangled.org/justingarrison.com/kvmm/tags/v0.2.5/download/kvmm-darwin-arm64.tar.gz"
      sha256 "af4709409d37b90e0f68374a882d73e1532ba8dbd5a4638362178ab7463dbded"
    end
    on_intel do
      url "https://tangled.org/justingarrison.com/kvmm/tags/v0.2.5/download/kvmm-darwin-amd64.tar.gz"
      sha256 "c20ceafeb5de84ec3cdb7bbf87785d0e9e9fd189b7450a1b646598872fe76c08"
    end
  end

  on_linux do
    on_arm do
      url "https://tangled.org/justingarrison.com/kvmm/tags/v0.2.5/download/kvmm-linux-arm64.tar.gz"
      sha256 "26e817a06b663a4f5758241f635efec6fde4d4de056f00c31d3899a38d3b2953"
    end
    on_intel do
      url "https://tangled.org/justingarrison.com/kvmm/tags/v0.2.5/download/kvmm-linux-amd64.tar.gz"
      sha256 "9c0e8d1d649be66fd3a65d266538c26916cff2afd4bbd82680fe053639507307"
    end
  end

  def install
    bin.install "kvmm"
  end

  def caveats
    <<~EOS
      To configure the CLI to connect to a remote server:
        echo "server = http://your-server:8080" > ~/.config/kvmm.conf

      To start the server locally:
        kvmm server -config /path/to/config.toml
    EOS
  end

  test do
    assert_match "KVMM", shell_output("#{bin}/kvmm help")
  end
end
