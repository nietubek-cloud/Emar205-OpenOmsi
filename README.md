# EMAR 205 v1.2

Bileterka 3D z terminalem płatniczym do **openOMSI 0.3.69**. Wersja Standard korzysta z taryfy Projektu Lublin. Nie trzeba edytować plików mapy.

<<<<<<< HEAD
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
=======

<img width="938" height="663" alt="image" src="https://github.com/user-attachments/assets/da5df6da-9345-4ace-9928-0e69880deb5c" />
<img width="823" height="585" alt="image" src="https://github.com/user-attachments/assets/9f68dd34-038a-495d-be0f-06770138a9b2" />
https://youtu.be/FVKqijIx9cc



Darmowa, nieoficjalna symulacja bileterki EMAR 205 z terminalem płatniczym. Zamontuj ją w kabinie, otwórz zmianę i sprzedawaj bilety pasażerom. Kasę obsługujesz myszą, klikając ekran, klawisze i wydruk w modelu 3D.

> **Pierwsza sprzedaż**  
> Włącz kasę → zatwierdź numer kierowcy przyciskiem **BILET** → wpisz **1234** → kliknij **BILET** dwa razy.  
> Przy płatności gotówką poczekaj na wpłatę → wybierz **B** → kliknij **BILET** → **kliknij wystający papier**, żeby przekazać bilet pasażerowi.

[Instalacja](#instalacja) · [Pierwsze uruchomienie](#pierwsze-uruchomienie) · [Sprzedaż](#sprzedaż) · [Klawisze](#klawisze) · [Rozwiązywanie problemów](#rozwiązywanie-problemów)


## Wymagania

- [openOMSI](https://openomsi.org/) z obsługą urządzeń `.device` i wtyczek Lua. Wersję 1.3 przygotowano dla **openOMSI 0.3.69**. Klasyczne OMSI 2 uruchomione bez openOMSI nie obsługuje tego dodatku.
- Autobus z możliwością montażu drukarki biletów i obsługi pasażerów u kierowcy. // Testowano na Autosan
- Mapa z działającą sprzedażą i co najmniej jednym biletem w lokalnej taryfie. Nie musisz instalować Projektu Lublin ani edytować plików `.otp`.

To wersja beta. Zgodność zależy od autobusu, mapy i wersji gry. Pierwszą próbę najlepiej przeprowadzić w trybie jednoosobowym.

## Instalacja
(skrót)
Wypakuj, wrzuć do folderu z openomsi, uruchom wtyczke, uruchom gre, dodaj biletarke do kabiny.
### 1. Skopiuj pliki
>>>>>>> d8447e23a1ad578bd1be4c0c3a17890d72890c73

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

<<<<<<< HEAD
Poczekaj na pasażera. Kliknij **B**, żeby wybrać zamówiony bilet, a następnie **BILET**.
=======
| Opcja | Zalecane ustawienie | Efekt |
| --- | --- | --- |
<img width="782" height="133" alt="image" src="https://github.com/user-attachments/assets/e25c90f6-f65a-485c-91d3-5cca621e85d2" />

>>>>>>> d8447e23a1ad578bd1be4c0c3a17890d72890c73

- **Gotówka** — kasa automatycznie pobierze pieniądze i rozliczy resztę.
- **Karta** — poczekaj na akceptację i wydruk. Jeśli terminal odrzuci płatność, ponownie kliknij **BILET**.

<<<<<<< HEAD
**Kliknij papier wystający z głównej drukarki**, żeby oderwać bilet i przekazać go pasażerowi.

Chcesz sprawdzić druk bez pasażera? Wybierz ręcznie **30** lub **U30**, kliknij **BILET** i oderwij wydruk próbny.
=======
1. Uruchom grę i wczytaj autobus.
2. Otwórz **Wyposażenie autobusu** i kliknij **+ Drukarka biletów**.
3. Wybierz **EMAR 205** 
4. Suwakami ustaw położenie, obrót i pochylenie. Sprawdź z fotela kierowcy, czy widzisz ekran, klawiaturę, czytnik oraz obie szczeliny drukarek.
5. Kliknij **Zamontuj i wczytaj autobus ponownie**. Powtórz montaż w każdym kolejnym modelu autobusu.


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
>>>>>>> d8447e23a1ad578bd1be4c0c3a17890d72890c73
