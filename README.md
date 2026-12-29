# TinyASR – dodatek Home Assistanta

Polskie rozpoznawanie mowy offline dla asystenta głosowego, przez protokół Wyoming. Tylko `amd64`.

| Ścieżka | Co to jest |
|---|---|
| `tinyasr/config.yaml`, `run.sh`, `translations/` | dodatek: opcje, start, zgłoszenie do Home Assistanta |
| `tinyasr/src/` | serwer Wyoming (Rust) |
| `tinyasr/patches/` | nasze zmiany w silniku TinyASR |
| `tinyasr/Dockerfile` | budowa; wersja silnika w `TINYASR_REV`, model w `MODEL` |
| `tinyasr/tests/` | testy działającego serwera |

Opis dla użytkownika: [tinyasr/DOCS.md](tinyasr/DOCS.md).

## Instalacja lokalna

Skopiuj folder `tinyasr` do `/addons/tinyasr` na Home Assistancie, w sklepie z dodatkami wybierz **Sprawdź aktualizacje** i zainstaluj **TinyASR** z dodatków lokalnych.

## Nowa wersja

1. W folderze `tinyasr` przygotuj `vendor/tinyasr` (te same kroki co w `Dockerfile`) i uruchom `cargo test --release`.
2. Uruchom serwer i sprawdź go nagraniami:

   ```
   python tests/fetch_audio.py testdata
   uv run --no-project --with piper-tts --with numpy tests/make_commands.py testdata/voice/gosia.onnx testdata/commands
   uv run --no-project --with wyoming --with numpy tests/test_server.py 127.0.0.1 10300 testdata --show
   ```

3. Podnieś `version` w `config.yaml` i dopisz `CHANGELOG.md`.

Wynik wersji 1.0.0: 6,9% błędnych słów na 40 nagraniach FLEURS. Mediana czasu odpowiedzi na komendę na i5-8250U: ok. 0,4 s z AVX2, ok. 0,5 s z samym AVX (4 wątki, beam 4).

## Autor i licencja

Autor dodatku: **WERA.IT**, repozytorium: [github.com/Betoniara/ha-tinyasr](https://github.com/Betoniara/ha-tinyasr).

GPL-3.0-or-later. Pochodzenie kodu jest w [DOCS.md](tinyasr/DOCS.md).
