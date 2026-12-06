cask "soulance-os" do
  version "0.1.64"

  url "https://github.com/Soulance-AI-Platform/soulance-os-releases/releases/download/soulance-v0.1.64/Soulance-OS-0.1.64-arm64.dmg"
  sha256 "a47014bc0bdf632cab8e5cd0e307218a5303656383a7715ec420a648e401d99a"
  depends_on arch: :arm64

  name "Soulance OS"
  desc "Агент со знаниями компании"
  homepage "https://os.soulance.ru"

  app "Soulance OS.app"

  # Сборка подписана «для себя», а не сертификатом Apple, поэтому
  # ставить нужно с --no-quarantine — иначе macOS скажет, что файл
  # повреждён.
  caveats <<~EOS
    Ставь командой:
      brew install --cask --no-quarantine soulance-os
  EOS
end
