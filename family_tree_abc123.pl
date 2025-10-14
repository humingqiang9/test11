% База фактов о семье

% Предикат 'parent(Parent, Child)' означает, что Parent - родитель Child
parent(иван, мария).
parent(иван, алексей).
parent(мария, дмитрий).
parent(алексей, анастасия).
parent(алексей, павел).

% Предикат 'male(Person)' указывает, что Person - мужчина
male(иван).
male(алексей).
male(дмитрий).
male(павел).

% Предикат 'female(Person)' указывает, что Person - женщина
female(мария).
female(анастасия).

% Правило 'father(Father, Child)' выводится из 'parent' и 'male'
father(Father, Child) :- parent(Father, Child), male(Father).

% Правило 'mother(Mother, Child)' выводится из 'parent' и 'female'
mother(Mother, Child) :- parent(Mother, Child), female(Mother).

% Правило 'grandparent(Grandparent, Grandchild)' - это родитель родителя
grandparent(Grandparent, Grandchild) :- parent(Grandparent, Parent), parent(Parent, Grandchild).

% Правило 'sibling(X, Y)' означает, что X и Y - братья или сестры (не идентичные)
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.