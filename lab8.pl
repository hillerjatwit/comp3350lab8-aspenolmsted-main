/* 
    COMP3350 lab8 - Prolog sets
*/

/* insert your facts and rules under this comment */

isMember(X, [X|_]).
isMember(X, [_|T]) :- 
    isMember(X, T).

setDiff([], _, []).
setDiff([H|T], L2, R) :-
    isMember(H, L2),
    setDiff(T, L2, R).
setDiff([H|T], L2, [H|R]) :-
    \+ isMember(H, L2),
    setDiff(T, L2, R).


