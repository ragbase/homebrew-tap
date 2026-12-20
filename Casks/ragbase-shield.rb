cask "ragbase-shield" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.6"
  sha256 arm:   "451c500f620a3541d05a1b8ce1aab24bfb01217d0802af4415a2c0f0f305d37d",
         intel: "0f5fb5f8e080c820f1cdc6494ca80d4ecf063a3d13da234f341c35b2055e8c7f"

  url "https://github.com/ragbase/ragbase-shield/releases/download/v#{version}/RAGbase-Shield-#{version}-#{arch}.pkg",
      verified: "github.com/ragbase/ragbase-shield/"
  name "RAGbase Shield"
  desc "Local, reversible PII pseudonymisation for Claude, ChatGPT, and MCP clients"
  homepage "https://shield.ragbase.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  pkg "RAGbase-Shield-#{version}-#{arch}.pkg"

  uninstall pkgutil: "ai.ragbase.shield"

  caveats <<~EOS
    RAGbase Shield runs 100% locally with zero network calls and zero telemetry.
    Run `ragbase-shield doctor` to verify your installation or open Shield Desk via `ragbase-shield desk`.
  EOS
end
