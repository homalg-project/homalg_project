# SparseMatrix( nrows, ncols, indices, entries[, R] ) over GF(2)
# https://github.com/homalg-project/homalg_project/issues/195
# https://github.com/homalg-project/homalg_project/issues/604
gap> START_TEST( "SparseMatrixWithEntriesGF2.tst" );
gap> F := GF(2);;
gap> indices := [ [ 1, 3 ], [ 2, 4 ] ];;
gap> entries := [ [ 1, 1 ], [ 1, 1 ] ] * One( F );;
gap> expected := SparseMatrix( 2, 5, indices );;

# with and without the ring
gap> sm := SparseMatrix( 2, 5, indices, entries, F );
<a 2 x 5 sparse matrix over GF(2)>
gap> IsSparseMatrixGF2Rep( sm );
true
gap> sm = expected;
true
gap> SparseMatrix( 2, 5, indices, entries ) = expected;
true
gap> TransposedSparseMat( sm ) = TransposedSparseMat( expected );
true
gap> Display( TransposedSparseMat( sm ) );
 1 .
 . 1
 1 .
 . 1
 . .
gap> Rank( sm );
2

# matrices without nonzero entries
gap> SparseMatrix( 2, 3, [ [ ], [ ] ], [ [ ], [ ] ], F ) = SparseZeroMatrix( 2, 3, F );
true
gap> SparseMatrix( 0, 3, [ ], [ ], F ) = SparseZeroMatrix( 0, 3, F );
true

# a zero, or an element of a larger field, must not silently become a one
gap> SparseMatrix( 1, 2, [ [ 1, 2 ] ], [ [ 0, 1 ] ] * One( F ), F );
Error, over GF(2) all <entries> must be one
gap> SparseMatrix( 1, 2, [ [ 1, 2 ] ], [ [ Z(2)^0, Z(4) ] ], F );
Error, over GF(2) all <entries> must be one

# other rings, and the ring "unknown" of empty matrices, are not affected
gap> sm := SparseMatrix( 2, 3, [ [ 2 ], [ 1, 3 ] ], [ [ 1 ], [ 2, 2 ] ] * One( GF(3) ) );
<a 2 x 3 sparse matrix over GF(3)>
gap> IsSparseMatrixRep( sm );
true
gap> EntriesOfSparseMatrix( sm ) = [ [ 1 ], [ 2, 2 ] ] * One( GF(3) );
true
gap> IsSparseMatrixRep( SparseMatrix( 2, 0, [ [ ], [ ] ], [ [ ], [ ] ], "unknown" ) );
true
gap> IsSparseMatrixRep( SparseMatrix( [ ] ) );
true
gap> STOP_TEST( "SparseMatrixWithEntriesGF2.tst" );
