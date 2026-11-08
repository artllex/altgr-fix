<p align="center"><img src="product/source/assets/altgr-fix.png" width="128" alt="ALTGR FIX"></p>

# ALTGR FIX

**Blokada AltGr + lewy klik w aplikacji ChatGPT na Windows. Zwykły Ctrl+klik pozostaje dostępny.**

A small Windows tray utility that blocks AltGr + left click over the ChatGPT desktop app while preserving ordinary Ctrl+click.

## Po co?

Edytor ChatGPT może po kliknięciu z klawiszem modyfikującym zaznaczyć cały akapit i pokazać niebieską ramkę. Następna wpisana litera może wtedy zastąpić zaznaczony tekst. AltGr+klik odtwarza ten objaw w przetestowanej wersji aplikacji.

ALTGR FIX ignoruje lewy klik tylko wtedy, gdy **fizycznie wciśnięty jest prawy Alt** i wskaźnik znajduje się nad oknem procesu `ChatGPT.exe`. Pomaga uniknąć uruchomienia tej funkcji np. przez niezamierzone dotknięcie touchpada podczas pisania polskich znaków.

## Pobieranie i instalacja

1. Otwórz [najnowsze wydanie](https://github.com/Artllex/altgr-fix/releases/latest).
2. Pobierz `ALTGR-FIX-Setup-0.2.0.exe` i uruchom instalator.
3. Wybierz opcjonalny autostart i uruchom ALTGR FIX po instalacji.

Instalator działa dla bieżącego użytkownika. Nie wymaga administratora ani osobno zainstalowanego AutoHotkey. Domyślna lokalizacja to `%LOCALAPPDATA%\Programs\ALTGR FIX`.

Wymagania: Windows 10/11 z obsługą aplikacji x64 oraz aplikacja desktopowa ChatGPT uruchamiana jako `ChatGPT.exe`.

## Działanie

| Sytuacja | Zachowanie |
|---|---|
| AltGr + lewy klik nad ChatGPT | Klik zablokowany |
| Ctrl + lewy klik bez AltGr | Klik działa normalnie |
| Zwykły lewy klik | Klik działa normalnie |
| Pisanie z AltGr, np. polskie litery | Skrypt nie blokuje klawiszy |
| Kliknięcia w innych aplikacjach | Skrypt nie blokuje kliknięć |

Blokada obejmuje całe okno aplikacji ChatGPT, a nie tylko pole wiadomości. Nie obejmuje ChatGPT otwartego w przeglądarce. Prawy Alt jest rozpoznawany fizycznie niezależnie od układu klawiatury.

Ikona w zasobniku udostępnia opcje **Ochrona aktywna** i **Zakończ ALTGR FIX**. Wstrzymanie ochrony przywraca również AltGr+klik.

Program działa lokalnie, nie komunikuje się z siecią i ma wyłączoną historię klawiszy. Nie zmienia plików ChatGPT ani plików systemowych.

## Aktualizacja wcześniejszego skryptu

Po uruchomieniu skompilowanej aplikacji program zatrzymuje wcześniejszy `ChatGPT-ClickGuard.ahk` w folderze Autostart i zachowuje jego kopię z rozszerzeniem `.disabled-by-altgr-fix`. Rozpoznaje wcześniejszy skrypt po nazwie, ścieżce i charakterystycznej nazwie funkcji. Nie zmienia innych skryptów AutoHotkey.

Odinstalowanie usuwa pakiet i jego wpis autostartu. Wcześniejszy skrypt pozostaje wyłączony.

## Kompilacja

Sprawdzone narzędzia:

- AutoHotkey v2.0.19 x64 oraz Ahk2Exe;
- Inno Setup 6.7.3;
- opcjonalnie Python i Pillow 12 do ponownego wygenerowania ikony.

```powershell
powershell -ExecutionPolicy Bypass -File .\product\source\build.ps1
```

Możesz podać własne lokalizacje przez `-AutoHotkeyRoot` i `-InnoCompiler`. Wynik trafia do `product/builds/0.2.0/`.

Źródło aplikacji: [ChatGPT-ClickGuard.ahk](product/source/ChatGPT-ClickGuard.ahk). Ikona jest dostępna w formatach [SVG](product/source/assets/altgr-fix.svg), [PNG](product/source/assets/altgr-fix.png) i [ICO](product/source/assets/altgr-fix.ico).

## Sprawdzenie wydania 0.2.0

Sprawdzenie składni, kompilacja, test instalacji, ponownej instalacji i odinstalowania zakończyły się poprawnie. Próba zainstalowanego EXE z parametrem `--stop` zakończyła się kodem 0.

Automatyczny test pakietu nie uruchamiał ochrony ani autostartu. Działanie Ctrl+klik i AltGr+klik po zmianie nie zostało jeszcze potwierdzone osobnym testem na fizycznej klawiaturze. Instalator nie jest podpisany cyfrowo.

## Licencja

GPL-2.0-or-later, zgodnie z [LICENSE](LICENSE). Pakiet zawiera runtime AutoHotkey, jego licencję oraz skrypt źródłowy. Kod runtime dla użytej wersji: [AutoHotkey v2.0.19](https://github.com/AutoHotkey/AutoHotkey/tree/v2.0.19).

Niezależny projekt; nie jest produktem OpenAI ani Microsoft.