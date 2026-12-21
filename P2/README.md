Projekt 2 - stabilność i dokładność metod do URRZ

Mamy dwa układy równań różniczkowych (a) i (b) i dwie metody: AB4 (Adams-Bashforth rzędu 4, jawna) i E2 (dwukrokowa niejawna metoda Eulera). Chcemy się dowiedzieć, do jakiego kroku $h$ każda metoda jest stabilna (nie "wybucha") i jak szybko maleje jej błąd, kiedy zmniejszamy $h$. Wszystko odpala się z main.m, a poniżej idziemy po kolei tak, jak idzie main.m.


Krok 1: współczynniki metod

Na początku main.m zapisujemy obie metody w jednej ogólnej postaci:

$$\sum_{k=0}^{K} a_k y_{n-k} + h \sum_{k=0}^{K} b_k f_{n-k} = 0, \qquad a_0 = -1$$

Żeby dostać $a$ i $b$, przenosimy wszystko we wzorze metody na jedną stronę i patrzymy, co stoi przy czym. AB4 to $y_n = y_{n-1} + \frac{h}{24}(55 f_{n-1} - 59 f_{n-2} + 37 f_{n-3} - 9 f_{n-4})$, więc a = [-1 1 0 0 0] i b = [0 55 -59 37 -9]/24. E2 to $y_n = y_{n-2} + 2h f_n$, więc a = [-1 0 1] i b = [2 0 0]. W AB4 $b_0 = 0$, bo nie ma $f_n$ (metoda jawna), a w E2 $b_0 = 2$, bo $f_n$ jest (metoda niejawna).

Te wektory są potrzebne tylko do teorii stabilności. Same metody liczymy normalnie ze wzorów.


Krok 2: obszary stabilności

Stabilność sprawdzamy na równaniu testowym $y' = \lambda y$. Gdy $\mathrm{Re}\,\lambda < 0$, prawdziwe rozwiązanie maleje, a metoda jest stabilna, jeśli wynik numeryczny też maleje. Po wstawieniu $f = \lambda y$ do ogólnej postaci dostajemy wielomian

$$\sum_{k=0}^{K} (a_k + h\lambda\, b_k)\, z^{K-k} = 0$$

i jest stabilnie, jeśli wszystkie jego pierwiastki mają $|z| < 1$. Tym zajmuje się max_pierwiastek.m: dla danego $h\lambda$ liczy pierwiastki (roots) wielomianu o współczynnikach $a + h\lambda\, b$ i zwraca największy moduł.

Na granicy stabilności $|z| = 1$, czyli $z = e^{j\varphi}$. Po wstawieniu i wyliczeniu $h\lambda$ mamy wzór z tablicy na brzeg obszaru stabilności:

$$h\lambda(\varphi) = -\frac{\sum_k a_k e^{-jk\varphi}}{\sum_k b_k e^{-jk\varphi}}, \qquad \varphi \in [0, 2\pi]$$

Liczy go brzeg_obszaru.m. rysuj_obszar_stabilnosci.m sprawdza max_pierwiastek na siatce punktów, zamalowuje stabilne i dorysowuje brzeg. Brzeg musi leżeć na krawędzi zamalowanego obszaru, więc od razu widać, że obie funkcje liczą dobrze. Sam brzeg nie mówi, po której stronie jest stabilnie, dlatego potrzebny jest też max_pierwiastek.

Na pierwszym wykresie wychodzi, że AB4 ma mały obszar przy zerze (na osi rzeczywistej $h\lambda \in (-0{,}3;\ 0)$), a E2 jest stabilna wszędzie poza kołem o środku $0{,}5$ i promieniu $0{,}5$, czyli dla $\mathrm{Re}\,\lambda < 0$ przy każdym $h$.


Krok 3: układy (a.m i b.m)

main.m tworzy układy przez a(50, 20) i b(50, 10). Każdy zwraca strukturę u: równania u.f, jakobian u.J, warunek początkowy u.y0 oraz przedziały czasu u.T i u.T_dokl. v w równaniach to wektor $[x;\ y;\ z]$.

Przedziałów czasu treść nie podaje, więc dobraliśmy je sami. W (a) rozwiązanie robi kilka wygasających drgań i od ok. $t = 30$ już się nie zmienia, więc $T = 50$, a błąd metody powstaje do ok. $t = 20$, więc dokładność badamy na $T_{dokl} = 20$. W (b) układ drga z okresem ok. 10, więc $T = 50$ to ok. 5 okresów, a dokładność badamy na jednym okresie, bo na dłuższym E2 tłumi drgania i nie widać rzędu.

Jakobian $J = \partial f / \partial y$ to macierz pochodnych cząstkowych: wiersz to równanie, kolumna to zmienna ($x$, $y$, $z$). Potrzebujemy go do analizy stabilności (krok 5).


Krok 4: metody

W pętli main.m robi z metod funkcje zależne tylko od $T$ i $h$ (ab4 i e2), żeby dało się je przekazać do dalszych funkcji.

siatka.m robi siatkę czasu $t_n = n h$.

adams_bashforth4.m liczy AB4 ze wzoru z kroku 1. Do każdego kroku potrzebuje czterech poprzednich wartości, a na starcie mamy tylko $y_0$, więc $y_1, y_2, y_3$ liczymy RK4 (rk4_krok.m), który też jest rzędu 4. Jak wynik przekroczy $10^6$, uznajemy, że wybuchło, i resztę wypełniamy NaN.

euler_dwukrokowy.m liczy $y_n = y_{n-2} + 2h f(t_n, y_n)$. Szukane $y_n$ jest po obu stronach, więc w każdym kroku rozwiązujemy

$$G(y) = y - y_{n-2} - 2h f(t_n, y) = 0$$

funkcją fsolve z MATLAB-a, która rozwiązuje układy równań nieliniowych. Startuje z poprzedniej wartości $y_{n-1}$, bo jest blisko szukanej. Pierwszy krok $y_1$ liczymy zwykłym niejawnym Eulerem.


Krok 5: stabilność zmienna w czasie

rozwiazanie_wzorcowe.m to ode45 z tolerancją $10^{-12}$. Traktujemy go jako prawdziwe rozwiązanie i z nim porównujemy wyniki metod.

Nasze układy są nieliniowe, więc nie ma jednego $\lambda$. W każdym punkcie rozwiązania $y(t)$ układ zachowuje się lokalnie prawie jak liniowy, a rolę $\lambda$ grają wartości własne jakobianu $J(y(t))$. Jakobian w każdej chwili jest inny, więc punkty $h\lambda_i(t)$ przesuwają się po płaszczyźnie: w jednych chwilach są w obszarze stabilności, w innych nie. Dlatego sprawdzamy całe rozwiązanie, a nie jeden punkt.

h_max_w_czasie.m bierze 201 chwil od 0 do $T$, w każdej liczy jakobian w punkcie rozwiązania wzorcowego i jego wartości własne, a potem h_max_teoretyczne.m szuka największego $h$, przy którym wszystkie $h\lambda_i(t)$ leżą w obszarze (najpierw sprawdza $h$ co 0,003, a potem zawęża granicę bisekcją). Wychodzi $h_{max}(t)$, czyli największy stabilny krok w danej chwili. Krok, który jest stabilny przez cały czas, to najmniejsza z tych wartości: $h_{max} = \min_t h_{max}(t)$.

Wartości własne z $\mathrm{Re}\,\lambda \ge 0$ pomijamy, bo w tych kierunkach prawdziwe rozwiązanie samo nie maleje, więc nie wymagamy tego od metody. Bardzo małe części rzeczywiste (do $10^{-10}$) traktujemy jak zero.

modul_w_czasie.m robi to samo z drugiej strony: dla ustalonego $h$ liczy w każdej chwili największy moduł pierwiastka. Poniżej 1 znaczy, że w tej chwili krok jest w obszarze, a powyżej 1, że jest poza nim. Na wykresie "stabilność w czasie" są oba wykresy: u góry $h_{max}(t)$ z liniami dla dwóch badanych kroków ($0{,}9\,h_{max}$ i $1{,}25\,h_{max}$), a na dole moduł pierwiastka w czasie dla tych kroków (AB4) i dla $h = 1$ (E2).

rysuj_hlambda.m pokazuje wszystkie punkty $h\lambda_i(t)$ z całego czasu na tle obszaru stabilności: zielone są w obszarze, czerwone poza nim, szare to wartości z $\mathrm{Re}\,\lambda \ge 0$.


Krok 6: sprawdzenie na symulacjach

E2 puszczamy dla $h = 0{,}5;\ 1;\ 2;\ 5$ i wypisujemy największą wartość rozwiązania. Zostaje ona na poziomie rozwiązania wzorcowego, więc metoda się nie rozbiega. AB4 rysujemy przy $0{,}9\,h_{max}$ (cały czas w obszarze) i $1{,}25\,h_{max}$ (część czasu poza obszarem), a E2 przy $h = 1$.


Krok 7: dokładność

Jeśli metoda ma rząd $p$, to błąd $\approx C h^p$, czyli $\log(\text{błąd}) = \log C + p \log h$. Na wykresie log-log to prosta o nachyleniu $p$.

badanie_dokladnosci.m dla każdego $h$ puszcza metodę, liczy największą różnicę względem rozwiązania wzorcowego i na koniec dopasowuje prostą (polyfit) do $\log(\text{błąd})$ od $\log h$. Jej nachylenie to rząd. main.m rysuje to na wykresie log-log dla obu metod.


Wyniki

Układ (a): wszystkie wartości własne wzdłuż rozwiązania mają $\mathrm{Re}\,\lambda < 0$. $h_{max}(t)$ zaczyna od ok. 0,65, w okolicy $t = 4$ spada do 0,3603 i ustala się na 0,3875, więc $h_{max} = 0{,}3603$. Przy $0{,}9\,h_{max} = 0{,}324$ AB4 daje dobre rozwiązanie, a przy $1{,}25\,h_{max} = 0{,}450$ jest poza obszarem przez 95% czasu i wybucha ok. $t = 40$. E2 stabilna do $h = 5$. Rząd AB4 3,97, E2 0,97.

Układ (b): para wartości własnych okresowo zmienia znak części rzeczywistej, więc $h_{max}(t)$ faluje razem z drganiami i raz na okres spada do 0,4654, więc $h_{max} = 0{,}4654$. Przy $0{,}9\,h_{max} = 0{,}419$ AB4 jest stabilna, a przy $1{,}25\,h_{max} = 0{,}582$ wychodzi z obszaru tylko w krótkich oknach w każdym okresie (26% czasu), więc się nie rozbiega, ale traci dokładność. E2 stabilna do $h = 5$. Rząd AB4 3,97, E2 0,96.

W sumie AB4 jest dokładna, ale wymaga małego kroku. E2 jest stabilna przy każdym kroku, ale mało dokładna, a w (b) tłumi drgania, które powinny trwać. Stabilność zmienia się w czasie: krótkie wyjście poza obszar nie psuje rozwiązania, bo potem błędy znowu są tłumione, a psuje je dopiero długie przebywanie poza obszarem.
