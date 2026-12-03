# Sony Battery Popup – první prototyp

Projekt je připraven jako zdrojový základ SwiftUI aplikace pro iPhone.

## Co prototyp umí
- Zobrazuje rozhraní inspirované systémovým panelem baterie v iOS.
- Sleduje změnu audio výstupu pomocí veřejného API `AVAudioSession`.
- Zobrazuje název právě použitého audio výstupu, pokud je aplikace spuštěná.

## Co zatím neumí
- Nečte skutečná procenta levého a pravého WF-1000XM3 ani pouzdra.
- Nezobrazí vlastní plovoucí okno přes jinou aplikaci.
- Nespustí se sám na pozadí při připojení sluchátek.

iOS běžným aplikacím nedovoluje vykreslit vlastní okno nad ostatními aplikacemi. Aplikace bývá na pozadí pozastavena; oznámení o změně audio trasy lze zpracovávat v rámci běžící aplikace. Viz dokumentace Apple:
https://developer.apple.com/documentation/avfaudio/responding-to-audio-route-changes
https://developer.apple.com/documentation/xcode/configuring-background-execution-modes

Sony uvádí, že WF-1000XM3 zobrazují na iPhonu orientační stav baterie sluchátek přes Bluetooth HFP. Úroveň pouzdra lze kontrolovat v aplikaci Sony Headphones Connect při firmwaru 2.0.2 nebo novějším:
https://helpguide.sony.net/mdr/wf1000xm3/v1/en/print.pdf
https://www.sony.co.uk/electronics/support/wireless-headphones-bluetooth-headphones/wf-1000xm3/articles/00229327

## Sestavení
Projekt je potřeba otevřít v Xcode na macOS, nastavit vlastní Bundle Identifier a podepsat jej Apple ID. Samotný SideStore aplikaci sestavit neumí; slouží k instalaci/podepisování IPA.

Cílová platforma: iOS 17.0 nebo novější.
