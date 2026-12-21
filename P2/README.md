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

main.m tworzy układy przez a(50, 20) i b(100, 10). Każdy zwraca strukturę u: równania u.f, jakobian u.J, warunek początkowy u.y0, przedziały czasu u.T i u.T_dokl oraz punkt równowagi u.y_rown. v w równaniach to wektor $[x;\ y;\ z]$.

Przedziałów czasu treść nie podaje, więc dobraliśmy je sami. W (a) rozwiązanie od ok. $t = 30$ stoi w punkcie równowagi, więc $T = 50$, a błąd metody powstaje do ok. $t = 20$, więc dokładność badamy na $T_{dokl} = 20$. W (b) układ drga z okresem ok. 10, więc $T = 100$ to ok. 10 okresów, a dokładność badamy na jednym okresie, bo na dłuższym E2 tłumi drgania i nie widać rzędu.

Jakobian $J = \partial f / \partial y$ to macierz pochodnych cząstkowych: wiersz to równanie, kolumna to zmienna ($x$, $y$, $z$). Potrzebujemy go do stabilności (krok 5) i do metody Newtona w E2.

Punkt równowagi to miejsce, gdzie $f = 0$. W (a) rozwiązanie do niego zbiega, więc bierzemy stan w chwili $T$ z rozwiązania wzorcowego i doprecyzowujemy go Newtonem. W (b) tak się nie da, bo rozwiązanie cały czas krąży, a punktów równowagi jest nieskończenie wiele ($z = 4$, $y = 10 + 3x$). Bierzemy ten, który leży na naszej trajektorii: z dwóch pierwszych równań $(xy)' = 0$, więc $xy = 2 \cdot 7 = 14$, i wychodzi $3x^2 + 10x - 14 = 0$.


Krok 4: metody

W pętli main.m robi z metod funkcje zależne tylko od $T$ i $h$ (ab4 i e2), żeby dało się je przekazać do dalszych funkcji.

siatka.m robi siatkę czasu $t_n = n h$.

adams_bashforth4.m liczy AB4 ze wzoru z kroku 1. Do każdego kroku potrzebuje czterech poprzednich wartości, a na starcie mamy tylko $y_0$, więc $y_1, y_2, y_3$ liczymy RK4 (rk4_krok.m), który też jest rzędu 4. Jak wynik przekroczy $10^6$, uznajemy, że wybuchło, i resztę wypełniamy NaN.

euler_dwukrokowy.m liczy $y_n = y_{n-2} + 2h f(t_n, y_n)$. Szukane $y_n$ jest po obu stronach, więc w każdym kroku rozwiązujemy

$$G(y) = y - y_{n-2} - 2h f(t_n, y) = 0$$

metodą Newtona (newton.m). Newton w kółko poprawia $y$ o $\Delta y = -(\mathrm{d}G)^{-1} G$, gdzie $\mathrm{d}G = I - 2hJ$. Pierwszy krok $y_1$ liczymy zwykłym niejawnym Eulerem.


Krok 5: rozwiązanie wzorcowe i wartości własne

rozwiazanie_wzorcowe.m to ode45 z tolerancją $10^{-12}$. Traktujemy go jako prawdziwe rozwiązanie i z nim porównujemy wyniki metod.

Nasze układy są nieliniowe, więc nie ma jednego $\lambda$. Blisko punktu równowagi $y_r$ mamy $f(y) \approx J(y_r)\,(y - y_r)$, czyli układ zachowuje się prawie jak liniowy, a wartości własne jakobianu grają rolę $\lambda$. main.m liczy je przez eig(u.J(0, u.y_rown)).

h_max_teoretyczne.m szuka największego $h$, przy którym wszystkie $h\lambda_i$ leżą w obszarze stabilności, czyli max_pierwiastek daje wynik poniżej 1. Najpierw sprawdza $h$ co 0,01, aż trafi na niestabilne, a potem zawęża granicę bisekcją. Wartość własną 0 z układu (b) pomija, bo dla $h\lambda = 0$ zawsze jest pierwiastek $z = 1$. Dla E2 nic nie jest niestabilne, więc zwraca Inf.

Na wykresie z obszarem AB4 czerwone krzyżyki to $h\lambda_i$ dla $h = h_{max}$. Leżą na brzegu, czyli dokładnie tam, gdzie powinny.


Krok 6: stabilność w praktyce

h_max_eksperymentalne.m sprawdza to samo bez teorii: puszcza AB4 na prawdziwym układzie, zwiększa $h$ co 0,01, aż wynik wybuchnie (NaN albo wartości 10 razy większe niż w rozwiązaniu wzorcowym), i zawęża granicę bisekcją. Liczy na przedziale $5T$, bo tuż nad granicą błąd rośnie powoli i na krótkim przedziale nie zdążyłby wybuchnąć.

E2 nie wybucha, więc main.m tylko puszcza ją dla $h = 0{,}5;\ 1;\ 2;\ 5$ i wypisuje, że wynik jest ograniczony. Potem rysuje AB4 przy $0{,}95\,h_{max}$ i $1{,}05\,h_{max}$ (tuż poniżej i tuż powyżej granicy) oraz E2 przy $h = 1$.

Na koniec sprawdzamy to samo na dłuższych przedziałach ($20T$ i $100T$). W (a) dodatkowo rysujemy odległość od punktu równowagi dla AB4 przy $0{,}99$ i $1{,}01$ teoretycznego $h_{max}$. Poniżej granicy rozwiązanie zbiega do punktu równowagi, a powyżej już nie: nie rozbiega się do nieskończoności, ale zostaje w nim oscylacja rzędu 1. Dlatego samo kryterium "rozwiązanie ograniczone" trochę zawyża granicę.


Krok 7: dokładność

Jeśli metoda ma rząd $p$, to błąd $\approx C h^p$, czyli $\log(\text{błąd}) = \log C + p \log h$. Na wykresie log-log to prosta o nachyleniu $p$.

badanie_dokladnosci.m dla każdego $h$ puszcza metodę, liczy największą różnicę względem rozwiązania wzorcowego i na koniec dopasowuje prostą (polyfit) do $\log(\text{błąd})$ od $\log h$. Jej nachylenie to rząd. main.m rysuje to na wykresie log-log dla obu metod.


Wyniki

Układ (a): punkt równowagi $(2{,}98;\ 2{,}18;\ 2{,}35)$, wartości własne $-0{,}31 \pm 0{,}90j$ i $-0{,}32$. $h_{max}$ dla AB4 z teorii 0,3875, z eksperymentu 0,3959 (na dłuższych przedziałach 0,3922 i 0,3921). Powyżej 0,3875 rozwiązanie AB4 nie zbiega już do punktu równowagi. E2 stabilna do $h = 5$. Rząd AB4 3,97, E2 0,97.

Układ (b): punkt równowagi $(1{,}06;\ 13{,}19;\ 4)$, wartości własne $0$ i $\pm 0{,}64j$. $h_{max}$ dla AB4 z teorii 0,6721, z eksperymentu 0,7188 (tyle samo na dłuższych przedziałach). E2 stabilna do $h = 5$. Rząd AB4 3,97, E2 0,96.

W sumie AB4 jest dokładna, ale wymaga małego kroku. E2 jest stabilna przy każdym kroku, ale mało dokładna, a w (b) tłumi drgania, które powinny trwać. Teoria i eksperyment się zgadzają: w (a) różnica to ok. 2%, a w (b) eksperyment wychodzi trochę wyżej, bo teoria to przybliżenie liniowe wokół punktu równowagi, a trajektoria krąży daleko od niego.
