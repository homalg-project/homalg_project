gap> LoadPackage( "Gauss", false );
true
gap> m := SparseMatrix(1,1,[[1]]);
<a 1 x 1 sparse matrix over GF(2)>
gap> Print(m+m,"\n");
SparseMatrix( 1, 1, [ [  ] ], GF(2) )
gap> Print(m+m+m,"\n");
SparseMatrix( 1, 1, [ [ 1 ] ], GF(2) )
gap> Print(m*m,"\n");
SparseMatrix( 1, 1, [ [ 1 ] ], GF(2) )

# Test SparseMatrix works with ranges
gap> m := SparseMatrix(3,3,[[1..3],[1,3..3],[1,2,3]]);
<a 3 x 3 sparse matrix over GF(2)>
gap> Print(m+m,"\n");
SparseMatrix( 3, 3, [ [  ], [  ], [  ] ], GF(2) )
gap> Print(m+m+m,"\n");
SparseMatrix( 3, 3, [ [ 1, 2, 3 ], [ 1, 3 ], [ 1, 2, 3 ] ], GF(2) )
gap> Print(m*m,"\n");
SparseMatrix( 3, 3, [ [ 1, 3 ], [  ], [ 1, 3 ] ], GF(2) )

# Test that a sum does not share rows with its summands
gap> m := SparseMatrix(1,3,[[1,2]]);;
gap> z := SparseMatrix(1,3,[[]]);;
gap> for s in [ m+z, z+m ] do SetEntry(s,1,3,One(GF(2))); od;
gap> Print(m,"\n");
SparseMatrix( 1, 3, [ [ 1, 2 ] ], GF(2) )
gap> Print(z,"\n");
SparseMatrix( 1, 3, [ [  ] ], GF(2) )
