# Zmiany

## ALTGR FIX 0.2.0

Pierwsze publiczne wydanie narzędzia ograniczającego przypadkowe zaznaczanie akapitu w aplikacji ChatGPT na Windows.

### Działanie

- Blokuje **AltGr + lewy klik** nad oknem aplikacji `ChatGPT.exe`.
- Zachowuje zwykły **Ctrl+klik** oraz zwykłe kliknięcia.
- Nie blokuje wpisywania polskich znaków ani kliknięć w innych programach.
- Udostępnia ikonę w zasobniku z opcją wstrzymania ochrony i zakończenia programu.

### Instalacja

Pobierz **ALTGR-FIX-Setup-0.2.0.exe**. Instalator działa dla bieżącego użytkownika, bez administratora i bez osobnej instalacji AutoHotkey. Autostart oraz skrót menu Start są opcjonalne. Pakiet można usunąć przez ustawienia aplikacji Windows.

Archiwum **ALTGR-FIX-Portable-0.2.0.zip** zawiera samodzielny program, ikonę i źródła; uruchomienie wersji portable nie dodaje autostartu.

Po uruchomieniu aplikacja zastępuje wcześniejszy skrypt `ChatGPT-ClickGuard.ahk` w folderze Autostart, zachowując go jako wyłączoną kopię.

### Zakres i ograniczenia

- Windows 10/11 z obsługą aplikacji x64.
- Ochrona dotyczy całego okna ChatGPT, nie samego pola wiadomości.
- Nie obejmuje ChatGPT w przeglądarce.
- Rozpoznaje fizyczny prawy Alt; podczas jego przytrzymania lewy klik w ChatGPT jest celowo ignorowany.
- Instalator i aplikacja nie mają podpisu cyfrowego.

### Walidacja

Sprawdzenie składni, kompilacja oraz test instalacji, ponownej instalacji i odinstalowania zakończyły się poprawnie. Uruchomienie zainstalowanego EXE z parametrem `--stop` zwróciło kod 0. Automatyczny test pakietu odbył się bez uruchamiania ochrony i autostartu. Osobny test działania blokady na fizycznej klawiaturze po zmianie pozostaje niepotwierdzony.

Plik **SHA256SUMS.txt** zawiera sumy kontrolne załączników. Ikona jest dostępna jako ICO i PNG; jej źródło SVG znajduje się w repozytorium.

Licencja: GPL-2.0-or-later. Niezależny projekt, niepowiązany z OpenAI ani Microsoft.