Co mówić na oddaniu projektu 2


(a.m i b.m) "Badaliśmy dwie metody na dwóch układach z zadania."

(adams_bashforth4.m) "Pierwsza to Adams-Bashforth rzędu 4, metoda jawna."

(euler_dwukrokowy.m) "Druga to dwukrokowa niejawna metoda Eulera. W każdym kroku rozwiązujemy w niej równanie fsolve'em."

(rozwiazanie_wzorcowe.m) "Obie zaimplementowaliśmy sami, a ode45 z tolerancją 10^-12 służy nam tylko jako rozwiązanie wzorcowe do liczenia błędów."

(h_max_teoretyczne.m) "Maksymalny stabilny krok liczymy z teorii, czyli z wartości własnych jakobianu w punkcie równowagi i obszaru stabilności metody."

"Potem sprawdzamy na symulacjach, że poniżej tego kroku metoda jest stabilna, a powyżej już nie."

(badanie_dokladnosci.m) "Dokładność mierzymy jako błąd maksymalny względem wzorca dla różnych h i wyznaczamy z tego rząd metody."



Figure 1: obszary stabilności

"To obszary stabilności obu metod. Zamalowane są wartości hλ, dla których metoda jest stabilna, a linia to brzeg. AB4 ma mały obszar przy zerze, na osi rzeczywistej tylko od -0,3 do 0. Dwukrokowy Euler jest stabilny wszędzie poza kołem o środku 0,5 i promieniu 0,5, czyli w całej lewej półpłaszczyźnie. Już stąd widać, że AB4 będzie miała ograniczony krok, a Euler nie."


UKŁAD (a)

Konsola: punkt równowagi i wartości własne

"Najpierw liczymy punkt równowagi. To taki stan, w którym wszystkie pochodne są zerowe, więc układ przestaje się zmieniać. W układzie (a) rozwiązanie do niego z czasem dochodzi. Wyszedł (2,98; 2,18; 2,35).

W tym punkcie liczymy jakobian, bo blisko punktu równowagi układ zachowuje się prawie jak liniowy, a wartości własne jakobianu grają wtedy rolę λ z równania testowego. Wyszły -0,31 ± 0,90j i -0,32. Wszystkie mają ujemną część rzeczywistą, więc rozwiązanie do tego punktu zbiega. Teoretyczny maksymalny krok dla AB4 to 0,3875, a dla Eulera nieskończoność."

Figure 2: rozwiązanie wzorcowe

"Rozwiązanie wzorcowe robi kilka wygasających drgań i mniej więcej od t = 30 stoi w punkcie równowagi."

Figure 3: obszar AB4 z krzyżykami

"Krzyżyki to hλ dla h = 0,3875. Kiedy h rośnie, punkty hλ odjeżdżają od zera po prostych, a szukamy chwili, w której pierwszy wyjedzie z obszaru. Para zespolona -0,31 ± 0,90j trafia na brzeg, a wartość rzeczywista jest wtedy jeszcze w środku. Czyli krok ogranicza para zespolona, bo ma większy moduł."

Konsola: linijki E2

"Teraz sprawdzamy Eulera przy dużych krokach: 0,5, 1, 2 i 5. Liczba po lewej to największa wartość, jaka pojawiła się w całym rozwiązaniu. Gdyby metoda się rozbiegała, rosłaby do milionów. Tu zostaje około 3, czyli tyle, ile ma prawdziwe rozwiązanie. Euler się więc nie rozbiega nawet przy kroku 5, kiedy AB4 rozbiega się już przy 0,43."

Figure 4: AB4 poniżej i powyżej granicy

"Sprawdzenie teorii na symulacji. U góry krok 0,95 h_max: wynik pokrywa się ze wzorcem. Na dole 1,1 h_max: pod koniec rosną oscylacje, czyli metoda zaczyna się rozbiegać."

Figure 5: długi przedział

"Tu sprawdzamy granicę dokładniej: krok 1% poniżej i 1% powyżej teoretycznego h_max na długim przedziale. Poniżej rozwiązanie dochodzi do punktu równowagi aż do dokładności komputera. Powyżej błąd rośnie i rozwiązanie już nigdy nie dojdzie do punktu równowagi. Czyli teoretyczne h_max to dokładnie granica. Na krótkim przedziale tego nie widać, bo tuż nad granicą błąd rośnie bardzo powoli."

Figure 6: Euler przy h = 1

"Euler przy kroku 1, czyli ponad dwa razy większym niż granica AB4, jest dalej stabilny i dochodzi do dobrego punktu równowagi. Ale na początku wyraźnie odbiega od wzorca, bo jest mało dokładny. Pokazujemy x jako przykład, y i z wyglądają podobnie."

Figure 7: dokładność

"Błąd w zależności od kroku w skali log-log. Obie zależności to proste, a nachylenie to rząd metody: 3,97 dla AB4 i 0,97 dla Eulera, czyli zgodnie z teorią 4 i 1. Różnica jest ogromna: przy h = 0,1 AB4 ma błąd około 10^-4, a Euler około 0,2."


UKŁAD (b)

Konsola: punkt równowagi i wartości własne

"W układzie (b) rozwiązanie nie dochodzi do punktu równowagi, tylko cały czas krąży wokół niego. Punktów równowagi jest tu nieskończenie wiele, więc bierzemy ten, wokół którego krąży nasze rozwiązanie: (1,06; 13,19; 4). Wartości własne to 0 i ±0,64j. Część rzeczywista jest zerowa, więc drgania ani nie gasną, ani nie rosną. Teoretyczny krok dla AB4 to 0,6721."

Figure 8: rozwiązanie wzorcowe

"Rozwiązanie cały czas drga z okresem około 10 i nie wygasa, co zgadza się z wartościami własnymi ±0,64j."

Figure 9: obszar AB4 z krzyżykami

"Wartości własne ±0,64j razy h dają punkty na osi pionowej, które przy rosnącym h idą w górę i w dół. Obszar AB4 sięga po tej osi do ±0,43, więc granica to 0,64·h = 0,43, czyli h = 0,6721. Krzyżyk w zerze to wartość własna 0. Odpowiada temu, że iloczyn xy jest stały, czyli kierunkowi, w którym nic się nie zmienia, więc nie ogranicza kroku i ją pomijamy."

Konsola: linijki E2

"Euler znowu się nie rozbiega. Największa wartość to 14-17 przy 23 we wzorcu. Jest mniej, bo Euler tłumi drgania, co zaraz zobaczymy."

Figure 10: AB4 poniżej i powyżej granicy

"Przy 0,95 h_max rozwiązanie jest stabilne, choć widać ząbki, bo krok jest duży. Przy 1,1 h_max około t = 16 rozwiązanie wybucha."

Figure 11: Euler przy h = 1

"To najciekawszy wynik. Euler jest stabilny, nic się nie rozbiega, ale drgania, które powinny trwać, gasną w kilka jednostek czasu. Metoda jest stabilna, a mimo to daje jakościowo zły wynik, bo sztucznie tłumi drgania. Wynika to z teorii: dla czysto urojonej wartości własnej ta metoda co dwa kroki mnoży amplitudę przez liczbę mniejszą od 1, przy h = 1 przez około 0,6. Pokazujemy x, y i z zachowują się tak samo."

Figure 12: dokładność

"Rzędy znowu się zgadzają: 3,97 i 0,96. Błędy są większe niż w (a), bo układ cały czas drga. Przy h = 0,1 Euler ma błąd ponad 2, czyli tyle, co samo rozwiązanie."


Zakończenie

"Podsumowując: AB4 jest bardzo dokładna, rzędu 4, ale ma mały obszar stabilności, więc krok musi być mały: poniżej 0,3875 w (a) i około 0,67 w (b). Dwukrokowy Euler jest stabilny przy każdym kroku, ale ma tylko rząd 1, a w układzie (b) sztucznie tłumi drgania. Teoretyczne granice potwierdzają symulacje: w (a) teoria trafia dokładnie, a w (b) jest przybliżeniem, bo rozwiązanie krąży daleko od punktu równowagi.

Mieliśmy też wersję, w której szukaliśmy granicy doświadczalnie, zwiększając h, aż rozwiązanie się rozbiegło. Wychodziło około 0,39 i 0,72. Nie dołączyliśmy jej, bo wynik zależy od umownego kryterium. Czy według Pana warto ją dodać?"

