# EMAR 205 v1.2

Bileterka 3D z terminalem płatniczym do **openOMSI 0.3.69**. Wersja Standard korzysta z taryfy Projektu Lublin. Nie trzeba edytować plików mapy.

## Co nowego w v1.2?

- **Nowy terminal** z klawiaturą, czytnikiem NFC, diodami i animacją zbliżania karty.
- **Automatyczny wybór płatności.** Każdy wsiadający ma 80% szans na zakup. Przy podłączonym terminalu każdy kupujący ma 50% szans na płatność kartą i 50% na płatność gotówką.
- **Przycisk POS** pod włącznikiem odłącza i ukrywa terminal. Nowi kupujący płacą wtedy gotówką. Kliknij ponownie, żeby go podłączyć.
- **Osobny montaż terminala** w sekcji **Inne wyposażenie → EMAR POS 205**. To opcja eksperymentalna.
- **Dokładniejszy model kasy** ze śrubkami, tabliczką znamionową, metalowymi ząbkami i obracającą się rolką.
- **Druk wiersz po wierszu.** Tekst wysuwa się razem z papierem. Możesz też wydrukować bilet próbny bez pasażera i bez naliczania sprzedaży.

## Instalacja

1. Pobierz `EMAR-205-v1.2-Standard.zip` z sekcji **Releases** i rozpakuj archiwum.
2. W launcherze otwórz **Konfiguracja → Foldery tej kopii**. Sprawdź ścieżkę **Folder z zawartością**, a potem zamknij grę i launcher.
3. Skopiuj do tego folderu **Vehicles**, **Plugins** i **Fonts**. Przy aktualizacji zastąp pliki EMAR-a.
4. Uruchom launcher. W sekcji **Wtyczki → Zainstalowane** włącz `EMAR205.lua`.
5. W **Ustawieniach → Rozgrywka** ustaw poniższe opcje.

| Opcja | Ustawienie |
| --- | --- |
| Boarding | **The driver sells the ticket** |
| Payment | **Card only** |
| The change can run out | **Wyłączone** |

> **Dlaczego Card only?** EMAR sam ustawia kwotę wpłaty dla osób płacących gotówką. Dla pozostałych pasażerów gra wybiera kartę. Ta opcja wpływa też na autobusy bez EMAR-a.

## Montaż i pierwsze uruchomienie

1. Wczytaj autobus i otwórz **Wyposażenie autobusu → + Drukarka biletów → EMAR 205**.
2. Ustaw kasę suwakami i kliknij **Zamontuj i wczytaj autobus ponownie**. Terminal jest już po prawej stronie kasy.
3. Kliknij okrągły przycisk zasilania i poczekaj około 5 sekund.
4. Zatwierdź numer kierowcy **0247** klawiszem **BILET**. Wpisz PIN **1234** i kliknij **BILET** dwa razy, aby otworzyć zmianę.

## Pierwsza sprzedaż

Poczekaj na pasażera. Kliknij **B**, żeby wybrać zamówiony bilet, a następnie **BILET**.

- **Gotówka** — kasa automatycznie pobierze pieniądze i rozliczy resztę.
- **Karta** — poczekaj na akceptację i wydruk. Jeśli terminal odrzuci płatność, ponownie kliknij **BILET**.

**Kliknij papier wystający z głównej drukarki**, żeby oderwać bilet i przekazać go pasażerowi.

Chcesz sprawdzić druk bez pasażera? Wybierz ręcznie **30** lub **U30**, kliknij **BILET** i oderwij wydruk próbny.
