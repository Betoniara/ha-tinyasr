# TinyASR

Rozpoznawanie mowy po polsku (także czeski i słowacki) na samym procesorze. Internet jest potrzebny tylko przy budowaniu dodatku.

## Uruchomienie

1. Zainstaluj i uruchom dodatek. Instalacja kompiluje program na serwerze Home Assistanta.
2. **Ustawienia → Urządzenia i usługi**: potwierdź wykryty **Wyoming Protocol (TinyASR)**.
3. **Ustawienia → Asystenci głosowi**: w asystencie wybierz język polski i zamianę mowy na tekst **tinyasr**.

## Opcje

| Opcja | Domyślnie | Znaczenie |
|---|---|---|
| Język domyślny | `pl` | gdy asystent nie poda języka |
| Wątki CPU | 4 | najwyżej tyle, ile rdzeni ma maszyna |
| Dokładność (beam) | 4 | 1 najszybciej, 4 najdokładniej |
| Frazy do faworyzowania | 4 słowa | tylko słowa źle rozpoznawane; lista ma być krótka |
| Debug | wyłączony | zapisuje w logu rozpoznany tekst |

Zmiana opcji działa po restarcie dodatku. Czas każdego rozpoznania jest w logu.

## Ograniczenia

- Tylko procesory Intel i AMD 64-bit (`amd64`).
- Wyoming nie ma hasła ani szyfrowania. Port 10300 na hoście jest wyłączony; nie wystawiaj go do internetu.

## Autor, pochodzenie i licencja

Autor dodatku: **WERA.IT**, repozytorium: [github.com/Betoniara/ha-tinyasr](https://github.com/Betoniara/ha-tinyasr).

GPL-3.0-or-later. Serwer rozwijamy na bazie [jarekmor/TinyASR_HomeAssistant](https://github.com/jarekmor/TinyASR_HomeAssistant), opakowanie na bazie [grzestel/ha-addon-tinyasr](https://github.com/grzestel/ha-addon-tinyasr). Silnik i model: [dkaraush/tinyasr](https://github.com/dkaraush/tinyasr). Wykrywanie mowy: Silero VAD (MIT).
