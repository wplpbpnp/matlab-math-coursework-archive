%% Benjamin Stutzke and Amelia Becher: Math 461, Section 0121,October 7th 2019
%% Problem #1:
% Part 1:
B= [2,0,0;0,2,0;0,0,2;0,0,0];
C= [0,1;0,1;0,1;2,1];
D=[0,0,0,0];
A=[B,C;D,3]
%%
% Part 2:
A=randi([1,10],6,6);
B= A'*A;
B11=[B(1,1),B(1,2),B(1,3);B(2,1),B(2,2),B(2,3);B(3,1),B(3,2),B(3,3)];
B12=[B(1,4),B(1,5),B(1,6);B(2,4),B(2,5),B(2,6);B(3,4),B(3,5),B(3,6)];
B21=[B(4,1),B(4,2),B(4,3);B(5,1),B(5,2),B(5,3);B(6,1),B(6,2),B(6,3)];
B22=[B(4,4),B(4,5),B(4,6);B(5,4),B(5,5),B(5,6);B(6,4),B(6,5),B(6,6)];
C=inv(B11); E=B21*C; F=B22-(B21*C*B21');
I= eye(3); O= zeros(3);
L=[I,O; E,I];
D=[B11,O; O,F];
R=L*D*L';
Check= max(max(abs(B-R)))
%%
% Since the result of the check is very close to zero, L*D*L'=B.
%% Problem #2:
A=randi([1,10],7,7);
B=randi([1,10],7,7);
%%
% Part 1:
ans1= det(A*B)
ans2= det(A)*det(B)
%%
% This identitity holds 
%%
% Part 2:
ans1= det(A+B)
ans2= det(A)+det(B)
%% 
% This identitiy does not hold 
%% 
% Part 3:
ans1= det(inv(A))
ans2= 1/det(A)
%%
% This identity holds
%%
% Part 4:
O=zeros(7);
ans1= det([A,O;O,B])
ans2= det(A)*det(B)
%% 
% This identity holds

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

% 1 1 1 ... 1
% 1 2 2 ... 2
% 1 2 3 ... 3
% . . . ... .
% 1 2 3 ... n

% 1 1 1 ... 1
% 0 1 1 ... 1
% 0 1 2 ... 2
% . . . ... .
% 0 1 2 ... n-1

% 1 1 1 ... 1
% 0 1 1 ... 1
% 0 0 1 ... 1
% . . . ... .
% 0 0 1 ... n-2

% 1 1 1 ... 1
% 0 1 1 ... 1
% 0 0 1 ... 1
% . . . ... .
% 0 0 0 ... n-(n-1)

% n-(n-1) = 1
% This makes an upper triangular matrix with the diagonals of all 1
% The determinant is the product of the diagonals, which is always 1
%% Problem 5
V = randi([-10 10], [10 10]);
U = eye(10) + 1000*triu(V, 1);

det(U)
det(U.')
det(U * U.')
det(U) * det(U.')