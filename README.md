# EMAR 205 do openOMSI

**MultiMap 1.3 beta · Taryfa z Projektu Lublin · Standard i Compact**


<img width="938" height="663" alt="image" src="https://github.com/user-attachments/assets/da5df6da-9345-4ace-9928-0e69880deb5c" />
<img width="823" height="585" alt="image" src="https://github.com/user-attachments/assets/9f68dd34-038a-495d-be0f-06770138a9b2" />



Darmowa, nieoficjalna symulacja bileterki EMAR 205 z terminalem płatniczym. Zamontuj ją w kabinie, otwórz zmianę i sprzedawaj bilety pasażerom. Kasę obsługujesz myszą, klikając ekran, klawisze i wydruk w modelu 3D.

> **Pierwsza sprzedaż**  
> Włącz kasę → zatwierdź numer kierowcy przyciskiem **BILET** → wpisz **1234** → kliknij **BILET** dwa razy.  
> Przy płatności gotówką poczekaj na wpłatę → wybierz **B** → kliknij **BILET** → **kliknij wystający papier**, żeby przekazać bilet pasażerowi.

[Instalacja](#instalacja) · [Pierwsze uruchomienie](#pierwsze-uruchomienie) · [Sprzedaż](#sprzedaż) · [Klawisze](#klawisze) · [Rozwiązywanie problemów](#rozwiązywanie-problemów)

## Którą paczkę pobrać?

W sekcji **Releases** na GitHubie odszukaj wydanie **1.3**. Rozwiń **Assets** i wybierz archiwum z tabeli. Automatyczne archiwa GitHuba o nazwie „Source code” mogą mieć inną strukturę.

| Paczka | Dla kogo | Szerokość z terminalem | Głębokość |
| --- | --- | ---: | ---: |
| `EMAR-205-MultiMap-1.3-Lublin-Grafit-beta.zip` | Standard, do kabin z większym pulpitem | ok. 32 cm | ok. 24,6 cm |
| `EMAR-205-1.3-Sanbus-Compact.zip` | Compact, do Sanbusa i innych ciasnych kabin | ok. 24,9 cm | ok. 19,2 cm |

Obie paczki zawierają wtyczkę, czcionki i wybrany model. **Na początek wystarczy jedna paczka.** Compact ma 78% rozmiaru standardowego modelu, więc przyciski i napisy też są mniejsze. Obie wersje korzystają z tej samej taryfy i historii sprzedaży.

Masz już Standard 1.3 i chcesz dodać Compact? Skopiuj tylko folder `Vehicles/EMAR_205_Compact` do folderu `Vehicles`. Możesz mieć zainstalowane oba warianty. W jednym autobusie montuj tylko jeden.

## Wymagania

- [openOMSI](https://openomsi.org/) z obsługą urządzeń `.device` i wtyczek Lua. Wersję 1.3 przygotowano dla **openOMSI 0.3.69**. Klasyczne OMSI 2 uruchomione bez openOMSI nie obsługuje tego dodatku.
- Autobus z możliwością montażu drukarki biletów i obsługi pasażerów u kierowcy.
- Mapa z działającą sprzedażą i co najmniej jednym biletem w lokalnej taryfie. Nie musisz instalować Projektu Lublin ani edytować plików `.otp`.

To wersja beta. Zgodność zależy od autobusu, mapy i wersji gry. Pierwszą próbę najlepiej przeprowadzić w trybie jednoosobowym.

## Instalacja

### 1. Skopiuj pliki

1. Zamknij grę i launcher. Jeśli aktualizujesz starszą wersję, najpierw [zamknij zmianę](#raporty-i-zamykanie-zmiany) i zrób kopię plików EMAR-a oraz danych wtyczki poza folderem gry.
2. W launcherze w sekcji **Konfiguracja → Foldery tej kopii** sprawdź ścieżkę **Folder z zawartością**. Jeśli masz kilka wersji openOMSI, użyj ścieżki z tej, w której grasz.
3. Rozpakuj ZIP. Skopiuj **Vehicles**, **Plugins** i **Fonts** bezpośrednio do folderu z zawartością. Połącz istniejące foldery, zachowując pozostałe dodatki. Przy aktualizacji zastąp pliki EMAR-a.
4. Sprawdź poniższe ścieżki. Między folderem z zawartością a `Vehicles` nie powinno być dodatkowego katalogu o nazwie archiwum.

| Element | Ścieżka w folderze z zawartością |
| --- | --- |
| Standard | `Vehicles/EMAR_205/EMAR205.device` |
| Compact | `Vehicles/EMAR_205_Compact/EMAR205Compact.device` |
| Wspólna wtyczka | `Plugins/EMAR205.lua` |
| Czcionki i ich tekstury | `Fonts/E5Sans.oft`, `Fonts/E5QR.oft` oraz dołączone pliki BMP |

### 2. Włącz wtyczkę i sprzedaż

W launcherze otwórz **Wtyczki → Zainstalowane** i włącz `EMAR205.lua`. W ustawieniach ogólnych upewnij się, że opcja **Disable plugins** jest wyłączona. Zwykła wtyczka Lua otrzymuje wymagane uprawnienia automatycznie. Pełny dostęp do systemu nie jest potrzebny.

Wyłącz inne wtyczki zmieniające zamówienia pasażerów lub kwotę wpłaty. Pozostaw tylko jedną kopię `EMAR205.lua`.

W **Ustawieniach → Rozgrywka** ustaw poniższe opcje. Nazwy angielskie ułatwią znalezienie ich w częściowo przetłumaczonym menu.

| Opcja | Zalecane ustawienie | Efekt |
| --- | --- | --- |
| Boarding | **The driver sells the ticket** | Kupujący czeka, aż kierowca wyda bilet. |
| Payment | **Cash and card** | Gra wybiera gotówkę lub kartę. Do testu terminala wybierz **Card only**. |
| The change can run out | **Wyłączone** | Brak konkretnego nominału nie blokuje automatycznej reszty. |
| Passengers pay the exact fare | **Wyłączone** | Pasażer może zapłacić większą kwotą. Włącz tę opcję, jeśli chcesz zawsze otrzymywać odliczoną kwotę. |

### 3. Zamontuj kasę

1. Uruchom grę i wczytaj autobus.
2. Otwórz **Wyposażenie autobusu** i kliknij **+ Drukarka biletów**.
3. Wybierz **EMAR 205** lub **EMAR 205 Compact**. Terminal jest już częścią zestawu.
4. Suwakami ustaw położenie, obrót i pochylenie. Sprawdź z fotela kierowcy, czy widzisz ekran, klawiaturę, czytnik oraz obie szczeliny drukarek.
5. Kliknij **Zamontuj i wczytaj autobus ponownie**. Powtórz montaż w każdym kolejnym modelu autobusu.

**Wskazówka do Sanbusa** — ustaw Compact na wolnym fragmencie blatu po prawej stronie sterownika. Zostaw miejsce nad drukarką na wysuwany bilet oraz około 5 cm po prawej na animację karty. Sprawdź z boku, czy podstawa dotyka blatu. Jeśli fabryczna kasa przeszkadza, skorzystaj z dostępnych opcji wyposażenia pojazdu. Nie usuwaj fabrycznych plików.

## Pierwsze uruchomienie

1. Kliknij przycisk zasilania na obudowie. Poczekaj około 5 sekund na inicjalizację.
2. Zatwierdź domyślny numer kierowcy **0247** przyciskiem **BILET** lub wpisz własny numer od 1 do 4 cyfr.
3. Wpisz PIN **1234** i kliknij **BILET**.
4. Potwierdź otwarcie lub wznowienie zmiany kolejnym kliknięciem **BILET**. Przy wznawianiu użyj tego samego numeru kierowcy.

Kasa ma własny włącznik. Nie wymaga ręcznego wpisywania linii, brygady ani kursu. Jeśli gra udostępnia dane rozkładu, EMAR wykorzystuje je na ekranie i wydrukach. Zaloguj się przed wpuszczeniem pierwszych pasażerów.

## Sprzedaż

Panel obsługi pokazuje zamówienie pasażera i cenę. **B** wybiera zamówiony bilet bez drukowania. **BILET** uruchamia druk. To dwa różne klawisze.

### Gotówka

1. Poczekaj, aż pasażer złoży zamówienie i położy pieniądze.
2. Kliknij **B** lub wybierz właściwy bilet ręcznie. Sprawdź rodzaj i cenę.
3. Kliknij **BILET** i poczekaj, aż papier się wysunie.
4. Kliknij wydruk, żeby go oderwać. EMAR zleci grze zebranie wpłaty i przekazanie biletu. Po potwierdzeniu sprzedaży gra rozliczy należną resztę.

Przykład — za bilet za 2,80 zł pasażer płaci 5,00 zł. Reszta wynosi 2,20 zł. Przy standardowej konfiguracji nie musisz klikać monet ani używać skrótów do wydawania reszty.

### Karta

1. Gdy pasażer położy kartę, wybierz zamówiony bilet. Upewnij się, że w drukarce jest papier.
2. Kliknij **zielony przycisk** terminala, następnie **czytnik zbliżeniowy**.
3. Poczekaj na zakończenie autoryzacji i akceptację.
4. Kliknij **BILET** na kasie i oderwij wydruk z głównej drukarki.
5. Odbierz potwierdzenie z terminala, jeśli chcesz. Po około 4 sekundach terminal sam wraca do gotowości.

**Potwierdzenie z terminala nie zastępuje biletu.** Rodzaj wpłaty wybiera gra. Użycie terminala przy gotówce nie zmienia wpłaty pasażera na kartę. Przed zakończeniem operacji możesz anulować ją czerwonym przyciskiem terminala.

## Taryfa i pasażerowie

Przy wsiadaniu każda osoba ma **80% szans na zakup** i **20% na przejazd z własnym biletem**. Losowanie odbywa się osobno dla każdego pasażera, więc wśród dziesięciu osób nie zawsze będzie dokładnie ośmiu kupujących.

| Przycisk | Skrót w menu | Bilet | Cena na mapie z PLN |
| --- | --- | --- | ---: |
| **30** | M → 1 | Normalny 30-minutowy | 2,80 zł |
| **U30** | M → 2 | Ulgowy 30-minutowy | 1,40 zł |
| **24h** | M → 3 | Normalny dobowy | 13,00 zł |
| **U24** | M → 4 | Ulgowy dobowy | 6,50 zł |
| **CEN** | M → 5 | Jednoprzejazdowy w strefie płatnego parkowania | 1,00 zł |

Pasażerowie w wieku 1–23 lat losują bilety ulgowe, a od 25 lat normalne. W wieku 24 lat mogą wybrać oba warianty. **CEN** jest dostępny na klawiaturze, ale domyślnie pasażerowie go nie zamawiają.

Wtyczka podmienia nazwę i cenę nowego zamówienia. Jeśli mapa nie ma dokładnego odpowiednika, EMAR używa identyfikatora biletu z lokalnej taryfy. Gra nadal odpowiada za głosy i walutę. Nagranie może różnić się od zamówienia w panelu. Na mapach zagranicznych ceny zachowują te same wartości liczbowe w lokalnej walucie.

<details>
<summary>Opcjonalna zmiana częstotliwości zakupów</summary>

Po zamknięciu gry wykonaj kopię `Plugins/EMAR205.lua` poza folderem wtyczek. W edytorze tekstu zmień wartość od 0 do 100 w wybranym wierszu i zapisz plik w UTF-8.

- `local buyPercent=80` — szansa, że wsiadający pasażer kupi bilet. Do testów możesz ustawić `100`.
- `local cenPercent=0` — szansa na CEN wśród kupujących. Wartość `5` oznacza około 5% kupujących.

Uruchom grę ponownie. Zmiana dotyczy nowych pasażerów. Aktualizacja wtyczki może przywrócić domyślne wartości.

</details>

## Klawisze

Klawisze EMAR-a klikasz na modelu. Strzałka w tabeli oznacza kolejne kliknięcia.

| Klawisz | Działanie |
| --- | --- |
| **B** | Wybiera aktualne zamówienie pasażera. |
| **N / U** | Przełącza wariant normalny i ulgowy. |
| **C** | Czyści wpis lub anuluje wybór przed drukiem. |
| **BILET** | Zatwierdza wpis, drukuje bilet lub potwierdza operację. |
| **M** | Otwiera menu. |
| **M → 1–5** | Wybiera bilet z tabeli taryfowej. |
| **M → 6** | Otwiera zwrot biletu. |
| **M → 7** | Pokazuje dzienny raport terminala. |
| **M → 8 → BILET** | Drukuje raport zamknięcia zmiany. |
| **M → 9** | Otwiera pokrywę drukarki. |
| **Ctrl + J** na klawiaturze komputera | Pokazuje podsumowanie sprzedaży od uruchomienia wtyczki. |

## Zwroty, papier i wygaszacz

### Pomyłka przy sprzedaży

- **Przed wydrukiem** kliknij **C** i wybierz właściwy bilet.
- **Po wydruku** odczytaj sześciocyfrowy numer biletu. Jeśli papier nadal wystaje, zostaw go w drukarce. Wybierz **M → 6**, wpisz numer i potwierdź przyciskiem **BILET**. Oderwij protokół zwrotu. Jeśli pasażer wciąż czeka, wystaw właściwy bilet.
- **Po oderwaniu biletu** również możesz zarejestrować zwrot przez **M → 6**. Przy płatności kartą najpierw zakończ operację terminala.

Zwrot można zarejestrować tylko raz dla danego biletu. Protokół zapisuje korektę w rejestrze EMAR-a. Nie cofa pieniędzy, statystyk gry ani zakończonej obsługi pasażera.

### Wymiana rolki

**P100** oznacza 100 pozostałych wydruków. Bilety, protokoły i raporty zmianowe zużywają papier. Na ostatnich 10 wydrukach pojawia się czerwony pasek.

Wybierz **M → 9**, a następnie kliknij widoczną rolkę lub ponownie **9**. Pokrywa zamknie się, a licznik wróci do **P100**. Jeśli papier skończył się podczas płatności kartą, anuluj operację terminala przed wymianą rolki.

### Tryb nocny

Po 30 sekundach bezczynności kasa i terminal przygasają. Na ekranie pojawia się zegar oraz dostępne dane linii i przystanku. Kliknij dowolny ekran, aby wybudzić oba urządzenia. Pierwsze kliknięcie tylko wybudza ekran. Klawiatura podświetla się od 19:00 do 7:00 czasu gry.

## Raporty i zamykanie zmiany

- **Raport kartowy** — gdy terminal wróci do gotowości, wybierz **M → 7**. Raport pokazuje liczbę i sumę potwierdzonych sprzedaży obsłużonych w trybie terminala w danym dniu symulacji. Gra w zdarzeniu sprzedaży nie przekazuje rzeczywistej metody płatności.
- **Koniec pracy** — wybierz **M → 8 → BILET** i oderwij raport. Kasa wyłączy się. Raport pokazuje sprzedaż brutto i zwroty osobno. Przed drukiem możesz wycofać się przyciskiem **C**.
- **Przerwa** — wyłączenie przyciskiem zasilania pozostawia zmianę otwartą. Wznów ją z tym samym numerem kierowcy.

Dane znajdziesz w `Plugins/EMAR205.data/`. Nazwy zaczynają się od `lublin_map_<numer>_`. Numer zależy od nazwy mapy. Mapy o identycznej nazwie współdzielą dane.

| Końcówka nazwy pliku | Zawartość |
| --- | --- |
| `zmiana.txt` | Stan zmiany i liczniki |
| `dokumenty.csv` | Bilety, numery dokumentów i zwroty |
| `raporty_zmian.csv` | Zamknięte zmiany kierowców |
| `POS_DD-MM-RRRR.csv` | Dzienne transakcje terminala |
| `sprzedaz_pos.csv` | Sprzedaż z oznaczeniem trybu terminala |

W rejestrze dokumentów, raportach zmianowych i dziennych raportach POS kwoty są zapisane w setnych częściach waluty. Przykładowo `280` oznacza 2,80 zł na mapie z PLN. Zachowaj kopię całego folderu danych, jeśli chcesz przenieść historię i numerację.

## Rozwiązywanie problemów

| Objaw | Co sprawdzić |
| --- | --- |
| Brak EMAR-a na liście drukarek | Sprawdź aktywny folder zawartości i położenie pliku `.device`. Zamknij grę i otwórz ją ponownie po instalacji. |
| Kasa pokazuje „Wlacz EMAR205 Lua” | Włącz wtyczki globalnie i sprawdź `EMAR205.lua` w zakładce zainstalowanych wtyczek. Uruchom grę ponownie. |
| Brakuje napisów lub cyfr | Skopiuj cały folder `Fonts` wraz z plikami BMP. |
| Nikt nie kupuje | Sprawdź **Boarding**, aktywną wtyczkę i taryfę mapy. Testuj na nowych pasażerach po zamontowaniu kasy. Jeśli nikt nie wsiada, sprawdź kierunek, przystanek i drzwi. |
| Głos pasażera podaje inny bilet | Kieruj się panelem zamówienia i wybierz **B**. Nagrania pochodzą z lokalnej paczki głosów. |
| Pasażer czeka po wydruku | Kliknij papier z głównej drukarki. Sprawdź zgodność biletu z zamówieniem i komunikat o sprzedaży. Jeśli gra zgłasza brak reszty, sprawdź ustawienie **The change can run out** i przypisanie skrótu **Ctrl + T**. |
| Pasażerowie płacą tylko gotówką | Ustaw **Cash and card** lub **Card only** i sprawdź kolejnego kupującego. Wyłącz dodatki wymuszające wpłatę gotówki. |
| Komunikat „Blad zapisu” lub „Blad rejestru” | Sprawdź możliwość zapisu w folderze danych wtyczki i wolne miejsce na dysku. Zachowaj kopię rejestru. |
| Kasa znika za szybą z kamery zewnętrznej | Znane ograniczenie widoczności w części autobusów. Sprawdź widok z fotela kierowcy. Wersja 1.3 nie zmienia ustawień renderowania gry. |
| Model zasłania pulpit lub drzwi | Wybierz Compact i ponownie ustaw położenie. Po zamianie modelu wczytaj pojazd ponownie. |

### Zgłoszenie błędu

W zgłoszeniu na GitHubie podaj wersję openOMSI i EMAR-a, wariant Standard lub Compact, nazwę autobusu, mapę, ustawienia **Boarding** i **Payment** oraz kroki prowadzące do problemu. Przy błędach sprzedaży dopisz rodzaj biletu, metodę płatności i komunikat po oderwaniu wydruku. Dołącz zrzut ekranu oraz odpowiedni fragment `game.log` po usunięciu danych prywatnych.

## Odinstalowanie

Zamknij zmianę, usuń EMAR z wyposażenia autobusu i wczytaj pojazd ponownie. Po zamknięciu gry usuń folder wybranego modelu. Jeśli nadal używasz drugiego wariantu, zachowaj wspólną wtyczkę i czcionki. Po usunięciu obu wariantów możesz usunąć `Plugins/EMAR205.lua` oraz pliki czcionek dostarczone z paczką. Zachowaj folder danych, jeśli chcesz wrócić do zapisanej historii.

---

Dodatek służy wyłącznie do symulacji. Wydruki i płatności są fikcyjne. Projekt jest niezależny od producenta urządzenia i twórców openOMSI.

[Dokumentacja openOMSI](https://openomsi.org/docs/manual/) · [Obsługa wtyczek](https://openomsi.org/docs/plugins/installing-and-managing-plugins/) · [Ustawienia rozgrywki](https://openomsi.org/docs/launcher/gameplay-settings/)
