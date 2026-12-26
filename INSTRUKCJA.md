# Oświęcim — Miasto, które żyje: wersja w przeglądarce (1.2.0)

## Uruchomienie u siebie

Gry nie da się otworzyć dwuklikiem w `index.html`. Przeglądarka blokuje wczytywanie danych prosto z dysku, więc potrzebny jest mały lokalny serwer. Jest w tym katalogu.

- **Windows:** kliknij dwa razy `uruchom.bat`. Gra otworzy się pod adresem http://localhost:8060/. Zostaw czarne okno otwarte na czas gry. Niczego nie trzeba instalować. Jeśli Windows zapyta o plik pobrany z internetu, wybierz „Uruchom mimo to”.
- **macOS, Linux:** `python3 serwer.py`

Zapis gry jest przypisany do adresu razem z numerem portu. Zapis spod `localhost:8060` nie pojawi się na stronie w internecie.

## Czego potrzebuje gracz

- komputer z klawiaturą i myszą, ok. 3 GB wolnej pamięci
- aktualny Chrome, Edge albo Firefox z włączoną akceleracją sprzętową
- ok. 205 MB do pobrania przed pierwszym startem; pozostałe ok. 215 MB dociąga się w trakcie gry, a następnym razem wszystko wczytuje się z pamięci przeglądarki

## Publikacja w internecie

Wyślij **całą zawartość** katalogu, razem z podkatalogiem `dane`. To zwykłe pliki statyczne: bez bazy, PHP i specjalnych nagłówków. Strona musi działać przez **https**, bo bez tego przeglądarka nie zapamięta pobranych danych.

| Gdzie | Jak | Na co uważać |
|---|---|---|
| itch.io | Osobna instrukcja: `INSTRUKCJA_ITCH.md`. | limit 500 MB na całość, 200 MB na plik, 1000 plików: 419 MB i 687 plików, mieści się |
| Cloudflare Pages | Wgraj katalog jako projekt statyczny. Plik `_headers` zadziała sam. | limit 25 MiB na plik: największy ma ok. 20 MB |
| GitHub Pages | Wrzuć pliki do repozytorium razem z ukrytym plikiem `.nojekyll`. | 1 GB na stronę i ok. 100 GB transferu miesięcznie, czyli mniej więcej 240 pierwszych wizyt |
| Własny hosting (Apache) | Wyślij przez FTP. Plik `.htaccess` zadziała sam. | transfer: ok. 419 MB na każdego nowego gracza |

Limity sprawdzone 24.12.2026.

## Najprościej: itch.io

Wgraj `Oswiecim_1.2.0_web.zip`. Ustawienia krok po kroku są w `INSTRUKCJA_ITCH.md`.

## Aktualizacja gry

Wyślij nową wersję w miejsce starej. Części w `dane` mają w nazwie skrót zawartości, więc gracz pobierze tylko te, które się zmieniły. Najpierw wyślij `dane`, na końcu `index.html`. Zapisy graczy zostają, dopóki nie zmieni się adres strony.

## Zapis gry

- Zapisy z wersji 0.9.1 działają dalej, jeśli gra zostaje pod tym samym adresem.
- Leży w przeglądarce gracza, nie na serwerze. Przetrwa odświeżenie strony i ponowne uruchomienie przeglądarki.
- Zniknie po wyczyszczeniu danych strony, a w oknie prywatnym po jego zamknięciu.
- Nie przenosi się sam między komputerami, przeglądarkami ani z wersji Windows.

## Budowanie z projektu

    python3 narzedzia/web/zbuduj_web.py --godot sciezka/do/godot --cel nowy_katalog

Potrzebny jest Godot 4.4.1 z szablonami eksportu Web. Skrypt jest konieczny: wyjmuje tekstury realistycznego Zasola z paczki gry do osobnych plików w `dane`. Sam eksport z edytora (preset „Web”) ich nie zawiera.
