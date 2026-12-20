Projekt 2 - stabilność i dokładność metod do URRZ

Mamy dwa układy równań różniczkowych (a) i (b) i dwie metody: AB4 (Adams-Bashforth rzędu 4, jawna) i E2 (dwukrokowa niejawna metoda Eulera). Sprawdzamy, do jakiego kroku h metoda jest stabilna i jak szybko maleje błąd, kiedy zmniejszamy h. Wszystko odpala się z main.m.


Trochę teorii

Każdą metodę wielokrokową da się zapisać jako sum a_k y_{n-k} + h sum b_k f_{n-k} = 0, gdzie a_0 = -1. Dla AB4 wychodzi a = [-1 1 0 0 0] i b = [0 55 -59 37 -9]/24, a dla E2 a = [-1 0 1] i b = [2 0 0].

Wstawiamy równanie testowe y' = λy. Metoda jest stabilna, jeśli wszystkie pierwiastki z wielomianu sum (a_k + hλ b_k) z^(K-k) mają |z| < 1. Na granicy |z| = 1, czyli z = e^(jφ), i stąd wzór na brzeg obszaru stabilności: hλ = -sum a_k e^(-jkφ) / sum b_k e^(-jkφ), dla φ od 0 do 2π.

AB4 ma mały obszar stabilności przy zerze (na osi rzeczywistej od -0,3 do 0). E2 jest stabilna wszędzie poza kołem o środku 0,5 i promieniu 0,5, więc dla Re(λ) < 0 przy każdym h.

Nasze układy są nieliniowe, więc liczymy jakobian w punkcie równowagi (tam, gdzie f = 0) i jego wartości własne traktujemy jak λ. Warunek jest taki, że każde hλ musi leżeć w obszarze stabilności.

Z dokładnością jest tak, że błąd to mniej więcej C·h^p, więc na wykresie log-log wychodzi prosta o nachyleniu p, czyli rząd metody. AB4 powinna mieć 4, a E2 1.


Układy: a.m i b.m

Każdy z nich zwraca strukturę u z równaniami (u.f), jakobianem (u.J), warunkiem początkowym (u.y0), przedziałami czasu (u.T, u.T_dokl) i punktem równowagi (u.y_rown). v to wektor [x; y; z].

Przedziałów czasu treść nie podaje, więc dobieramy je sami: a(50, 20) i b(100, 10). W (a) rozwiązanie od ok. t = 30 stoi w punkcie równowagi, a błąd powstaje do ok. t = 20. W (b) układ drga z okresem ok. 10, więc T = 100 to ok. 10 okresów, a dokładność badamy na jednym okresie, bo na dłuższym E2 tłumi drgania i nie widać rzędu.

Punkt równowagi w (a) to stan w chwili T z rozwiązania wzorcowego, doprecyzowany Newtonem. W (b) tak się nie da, bo rozwiązanie cały czas krąży, a punktów równowagi jest nieskończenie wiele (z = 4, y = 10 + 3x). Bierzemy ten, który leży na naszej trajektorii: iloczyn xy jest stały i równy 14, więc 3x^2 + 10x - 14 = 0.


Metody

siatka.m robi siatkę czasu t_n = n·h.

adams_bashforth4.m liczy AB4 ze wzoru z treści. AB4 potrzebuje czterech poprzednich wartości, więc pierwsze trzy kroki liczymy RK4 (rk4_krok.m). Jak wynik przekroczy 1e6, uznajemy, że wybuchło, i resztę wypełniamy NaN.

euler_dwukrokowy.m liczy y_n = y_{n-2} + 2h·f(t_n, y_n). y_n jest po obu stronach, więc w każdym kroku rozwiązujemy G(y) = y - y_{n-2} - 2h·f(t_n, y) = 0 metodą Newtona (newton.m), z pochodną I - 2h·J. Pierwszy krok y_1 liczymy zwykłym niejawnym Eulerem.

rozwiazanie_wzorcowe.m to ode45 z tolerancją 1e-12. Z nim porównujemy nasze wyniki.


Stabilność z teorii

brzeg_obszaru.m liczy brzeg obszaru stabilności ze wzoru wyżej.

max_pierwiastek.m dla danego hλ liczy pierwiastki wielomianu o współczynnikach a + hλ·b i zwraca największy moduł. Poniżej 1 znaczy stabilnie.

rysuj_obszar_stabilnosci.m zamalowuje stabilne punkty i dorysowuje brzeg.

h_max_teoretyczne.m szuka największego h, przy którym wszystkie hλ są stabilne, najpierw co 0,01, a potem bisekcją. Wartość własną 0 z układu (b) pomijamy, bo dla niej zawsze jest pierwiastek równy 1.


Stabilność w praktyce

h_max_eksperymentalne.m puszcza AB4 na prawdziwym układzie i szuka największego h, przy którym wynik nie wybucha (wybuch to NaN albo wartości 10 razy większe niż w rozwiązaniu wzorcowym). Liczymy na przedziale 5T, żeby powolny wzrost błędu zdążył się pokazać. E2 nie wybucha, więc main.m sprawdza ją tylko dla h = 0,5, 1, 2 i 5.


Dokładność

badanie_dokladnosci.m dla każdego h liczy największą różnicę względem rozwiązania wzorcowego. Rząd metody to nachylenie prostej dopasowanej do log(błąd) od log(h).


main.m

Ustawia współczynniki metod i rysuje obszary stabilności. Potem dla obu układów liczy rozwiązanie wzorcowe, wartości własne i h_max z teorii i z eksperymentu, rysuje AB4 tuż poniżej i tuż powyżej granicy, E2 przy h = 1 i wykres dokładności. Razem wychodzi 11 wykresów.


Wyniki

Układ (a): punkt równowagi (2,98; 2,18; 2,35), wartości własne -0,31 ± 0,90j i -0,32. h_max dla AB4 z teorii 0,3875, z eksperymentu 0,3959. E2 stabilna do h = 5. Rząd AB4 3,97, E2 0,97.

Układ (b): punkt równowagi (1,06; 13,19; 4), wartości własne 0 i ± 0,64j. h_max dla AB4 z teorii 0,6721, z eksperymentu 0,7188. E2 stabilna do h = 5. Rząd AB4 3,97, E2 0,96.


Wnioski

AB4 jest dokładna, ale wymaga małego kroku. E2 jest stabilna przy każdym kroku, ale mało dokładna, a w (b) tłumi drgania, które powinny trwać. Teoria i eksperyment się zgadzają. W (a) różnica to ok. 2%, a w (b) eksperyment wychodzi trochę wyżej, bo teoria to przybliżenie liniowe wokół punktu równowagi, a trajektoria krąży daleko od niego.
