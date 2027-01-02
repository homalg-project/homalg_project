# If no ring is given, SparseMatrix must find one which contains all entries,
# not just the first one
gap> START_TEST( "SparseMatrixDefaultRing.tst" );

# an entry outside of GF(2) must not be dropped
gap> M := [ [ Z(2)^0, Z(4) ], [ 0*Z(2), Z(2)^0 ] ];;
gap> sm := SparseMatrix( M );
<a 2 x 2 sparse matrix over GF(2^2)>
gap> ConvertSparseMatrixToMatrix( sm ) = M;
true
gap> SparseMatrix( 2, 2, [ [ 1, 2 ], [ 2 ] ], [ [ Z(2)^0, Z(4) ], [ Z(2)^0 ] ] ) = sm;
true

# the first row is zero, and no single entry generates the ring
gap> SparseMatrix( [ [ 0*Z(2), 0*Z(2) ], [ Z(4), Z(8) ] ] );
<a 2 x 2 sparse matrix over GF(2^6)>

# Rank needs a field
gap> sm := SparseMatrix( [ [ 1, 1/2 ], [ 2, 1 ] ] );
<a 2 x 2 sparse matrix over Rationals>
gap> Rank( sm );
1

# the ring is unchanged if the first entry already determines it
gap> SparseMatrix( [ [ 1, 2 ] ] );
<a 1 x 2 sparse matrix over Integers>
gap> SparseMatrix( [ [ 1, 2 ] ] * One( GF(3) ) );
<a 1 x 2 sparse matrix over GF(3)>
gap> SparseMatrix( [ [ 1, 0, 1 ] ] * One( GF(2) ) );
<a 1 x 3 sparse matrix over GF(2)>
gap> RingOfDefinition( SparseMatrix( [ [ 1, 2 ] ] * One( Integers mod 8 ) ) ) = Integers mod 8;
true

# no nonzero entries
gap> RingOfDefinition( SparseMatrix( NullMat( 2, 3, GF(3) ) ) );
"unknown"
gap> RingOfDefinition( SparseMatrix( 2, 3, [ [ ], [ ] ], [ [ ], [ ] ] ) );
"unknown"
gap> RingOfDefinition( SparseMatrix( 0, 3, [ ], [ ] ) );
"unknown"
gap> STOP_TEST( "SparseMatrixDefaultRing.tst" );
