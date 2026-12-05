cask "soulance-os" do
  version "0.1.63"

  url "https://github.com/Soulance-AI-Platform/soulance-os-releases/releases/download/soulance-v0.1.63/Soulance-OS-0.1.63-arm64.dmg"
  sha256 "c8896621ec17e8d86e368b691adb5e314a84b7525f2f0f65efd1dc2770ca9c65"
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
