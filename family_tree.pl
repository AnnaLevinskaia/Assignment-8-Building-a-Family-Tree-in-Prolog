% Assignment 8: Building a Family Tree in Prolog
% Author: Anna Levinskaia

% -------------------------------
% Basic family facts
% -------------------------------

male(robert).
male(john).
male(michael).
male(david).
male(james).

female(linda).
female(mary).
female(susan).
female(emily).
female(sophia).

% Parent relationships
parent(robert, john).
parent(linda, john).

parent(robert, susan).
parent(linda, susan).

parent(john, emily).
parent(mary, emily).

parent(john, david).
parent(mary, david).

parent(susan, sophia).
parent(michael, sophia).

parent(susan, james).
parent(michael, james).

% -------------------------------
% Derived relationships
% -------------------------------

% X is a child of Y
child(X, Y) :-
    parent(Y, X).

% X is a grandparent of Y
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% X and Y are siblings if they share a parent
% and are not the same person
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% X and Y are cousins if their parents are siblings
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2),
    X \= Y.

% -------------------------------
% Recursive relationship
% -------------------------------

% Base case: X is a direct child of Y
descendant(X, Y) :-
    parent(Y, X).

% Recursive case: X is below one of Y's children
descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).
