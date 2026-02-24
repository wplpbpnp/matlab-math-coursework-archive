%% Problem 3
A = randi([-10 10], [4 5])
a  = det(A.' * A)
b = det(A * A.')

A = randi([-10 10], [4 5])
a  = det(A.' * A)
b = det(A * A.')

A = randi([-10 10], [4 5])
a  = det(A.' * A)
b = det(A * A.')

A = randi([-10 10], [4 5])
a  = det(A.' * A)
b = det(A * A.')

A = randi([-10 10], [4 5])
a  = det(A.' * A)
b = det(A * A.')

A = randi([-10 10], [4 5])
a  = det(A.' * A)
b = det(A * A.')

% The determinant of A.'*A is always less than A*A.'

%% Problem 4
A = [1 1 1;
     1 2 2;
     1 2 3;];

det(A) 

B = [1 1 1 1;
     1 2 2 2;
     1 2 3 3;
     1 2 3 4;];

det(B)
 
C = [1 1 1 1 1;
     1 2 2 2 2;
     1 2 3 3 3;
     1 2 3 4 4;
     1 2 3 4 5;];
 
det(C)

% I guess that the determinant will be 1

%% Problem 5
V = randi([-10 10], [10 10]);
U = eye(10) + 1000*triu(V, 1);

det(U)
det(U.')
det(U * U.')
det(U) * det(U.')