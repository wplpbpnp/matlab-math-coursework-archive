%% Benjamin Stutzke and Amelia Becher: Math 461, Section 0121, October 28th 2019
%% Problem #1:
w=[1;1;-1;-3];
A=[7,6,-4,1;-5,-1,0,-2;9,-11,7,-3;19,-9,7,1];
B=rref(A);
C=[A(:,1),A(:,2),A(:,3),w];
D=rref(C)
%% 
% The reduced row echelon form of the augmented matrix (with the column
% space of A and w) has a single solution, suggesting that w is in the column
% space of A. 
F=[null(A),w];
G=rref(F)
%%
% The reduced row echelon form of the augmented matrix (with the null space
% of A and w) is inconsistent, suggesting that w is not in the null space
% of A.

%% Problem #2:
A=randi([1,10],6,3)*randi([1,10],3,8);
rref(A)
%%
% The reduced row echelon form of A has 3 pivot columns, and thus it does
% indeed have a rank of 3. 
%%
N = null(A)
A*N
%%
% Since the result of the matrix A being multiplied by null(A) is very
% close to zero, we can say that A*null(A)=0 and thus the vectors calculated by Matlab are
% indeed in the null space. 
rref(N)
%%
% Given that this result has a pivot in every column, these vectors are
% linearly independent. 

%% 
% Since A*N=0, N is the basis of the null space of A. The null space is 
% equal to the span of its basis, thus the vectors in N must span the null space. 

%% Problem #3:
A=[12,-7,11,-9,5;-9,4,-8,7,-3;-6,11,-7,3,-9;4,-6,10,-5,12];
rref(A)
%%
% Because the reduced row echelon form of A has four pivot columns, it has
% a rank of 4 and thus spans R4.
A2=[12,-7,11,5;-9,4,-8,-3;-6,11,-7,-9;4,-6,10,12];
rref(A2)
%%
% The fourth column of the matrix can be deleted while still having the
% remaining columns span R4.

%% Problem #4
A = [8 4 -1 6 -1;
    9 5 -4 8 4;
    -3 1 -9 4 11;
    -6 -4 6 -7 -8;
    0 4 -7 10 -7;];

[B, pivots] = rref(A);
basis = A(:, pivots)

%% Problem #5
A = rand(4, 2)*rand(2, 4);
fprintf("The rank of A is: %d\n", rank(A));

b = rand(4, 1);

if(rank([A b]) == rank(A))
    fprintf("System is consistent.\n");
else
    fprintf("System is inconsistent.\n");
    
    x = lsqminnorm(A, b);
    
    fprintf("The least squares solution is unique because n = 4 >= rank(A)\n");
    
    error_v = b - (A*x);
    
    [B, pivots] = rref(A);
    col_space = A(:, pivots);
    [m, n] = size(col_space);
    
    for i=1:n
        dot(error_v, col_space(:, n))
    end
    
    fprintf("The dot products are all around 0, so the error vector is perpedicular to the column space of A\n");
    
    error = norm(error_v)
    
    for i=1:10
        x = rand(4, 1);
        if(norm(b - (A*x)) > error)
            fprintf("Larger\n");
        else
            fprintf("Smaller\n");
        end
    end
end
