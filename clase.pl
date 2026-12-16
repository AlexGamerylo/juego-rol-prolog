/*  Juego de rol: base de conocimiento y reglas.
    Hechos de personajes, misiones e inventarios, y reglas que los consultan. */

% personaje(Nombre, Nivel, Vida)
personaje('Elara', 5, 100).
personaje('Kael', 3, 80).
personaje('Rin', 7, 120).
personaje('Allancito', 1, 30).

% mision(Id, Nombre, Dificultad, XP)
mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del Dragon', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).

% inventario(Personaje, ListaDeObjetos)
inventario('Elara', [espada, escudo, pocion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).
inventario('Allancito', [manos, palos]).

% requiere(IdMision, Objeto): objeto necesario para aceptar la misión.
requiere(m2, escudo). requiere(m2, pocion).
requiere(m3, grimorio). requiere(m3, pocion).

% arma(Nombre, Danio, Elemento)
arma(espada, 15, fuego).
tiene('Allancito', arma(espada, 15, fuego)).



%!  xp_para_subir_nivel(+NivelActual, -XP) is det.
%   Cada nivel pide 30 XP más que el anterior.
xp_para_subir_nivel(NivelActual, XP) :-
    XP is NivelActual * 30.

%!  vida_restante(+VidaMax, +Danio, -Final) is det.
vida_restante(VidaMax, Danio, Final) :-
    Final is VidaMax - Danio.

%!  xp_acumulada(+Misiones, -Total) is det.
%   Suma 30 * N por cada misión; se resuelve por recursión en lugar de un ciclo.
xp_acumulada(0, 0).
% Caso recursivo: XP(N) = XP(N-1) + 30 * N
xp_acumulada(N, Total) :-
    N > 0,
    N1 is N - 1,
    xp_acumulada(N1, Prev),
    Total is Prev + (30 * N).

%!  dano_acumulado(+Golpes, -Total) is det.
%   Misma recursión que xp_acumulada/2, con 10 de daño por golpe.
dano_acumulado(0, 0).
dano_acumulado(N, Total) :-
    N > 0,
    N1 is N - 1,
    dano_acumulado(N1, Prev),
    Total is Prev + (10 * N).

%!  mismo_nivel(?P1, ?P2) is nondet.
%   P1 \= P2 evita que un personaje empareje consigo mismo.
mismo_nivel(P1, P2) :-
    personaje(P1, N, _),
    personaje(P2, N, _),
    P1 \= P2.
%!  vida_balanceada(?Personaje) is nondet.
%   Vida balanceada significa exactamente 100.
vida_balanceada(P) :-
    personaje(P, _, Vida),
    Vida =:= 100.

%!  mas_fuerte(?P1, ?P2) is nondet.
%   Compara por nivel, no por vida.
mas_fuerte(P1, P2) :-
    personaje(P1, N1, _),
    personaje(P2, N2, _),
    N1 > N2.

%!  mismo_objeto(?P1, ?P2, ?Objeto) is nondet.
mismo_objeto(P1, P2, Obj) :-
    inventario(P1, Lista1),
    inventario(P2, Lista2),
    member(Obj, Lista1),
    member(Obj, Lista2).

% ser(Tiempo, Persona, Numero, Forma): conjugaciones del verbo ser.
ser(presente, tercera, singular, "es").
ser(pasado, tercero, singular, "fue").
%!  conjugar_accion(+Verbo, +Tiempo, +Persona, +Numero, -Conjugado) is semidet.
%   Solo "ser" tiene conjugaciones; cualquier otro verbo se devuelve igual.
conjugar_accion(Verbo, Tiempo, Persona, Numero, C):-
    ( Verbo = "ser" -> 
        ser(Tiempo, Persona, Numero, C)
    ; C = Verbo ).

%!  puede_aceptar(?Personaje, ?IdMision) is nondet.
%   El nivel del personaje debe igualar o superar la dificultad.
puede_aceptar(Personaje, ID_Mision) :-
    personaje(Personaje, Nivel, _),
    mision(ID_Mision, _, Dificultad, _),
    Nivel >= Dificultad.
%!  tiene_requerido(?Personaje, ?Objeto) is nondet.
tiene_requerido(Personaje, Objeto) :-
    inventario(Personaje, Lista),
    member(Objeto, Lista).

%!  fusionar_equipo(+P1, +P2, -EquipoFusionado) is det.
%   Conserva los repetidos: append/3 no quita duplicados.
fusionar_equipo(P1, P2, EquipoFusionado) :-
    inventario(P1, L1), inventario(P2, L2),
    append(L1, L2, EquipoFusionado).

%!  generar_reporte(+Personaje, +IdMision, -Mensaje) is semidet.
%   Falla si el personaje no puede aceptar la misión.
generar_reporte(Personaje, MisionID, Mensaje) :-
    puede_aceptar(Personaje, MisionID),
    mision(MisionID, Nombre, _, XP),
    conjugar_accion("ser", presente, tercera, singular, F),
    atomic_list_concat(
        [Personaje, F, 'capaz de completar', Nombre, 'por', XP, 'XP'],
        ' ', Mensaje).

