gap> START_TEST( "InverseOfSubidentityMatrix" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;
gap> id := HomalgIdentityMatrix( 3, zz );;

# a left inverse of a nonsquare matrix is not a right inverse
gap> M := CertainColumns( id, [ 2, 3 ] );;
gap> L := LeftInverse( M );;
gap> IsOne( L * M );
true
gap> LeftDivide( M, HomalgMatrix( [ 1, 0, 0 ], 3, 1, zz ) );
fail
gap> RightInverse( M );
fail
gap> IsOne( L * RightInverse( L ) );
true
gap> LeftInverse( L );
fail

# a right inverse of a nonsquare matrix is not a left inverse
gap> M := CertainRows( id, [ 2, 3 ] );;
gap> R := RightInverse( M );;
gap> IsOne( M * R );
true
gap> RightDivide( HomalgMatrix( [ 1, 0, 0 ], 1, 3, zz ), M );
fail
gap> LeftInverse( M );
fail
gap> IsOne( LeftInverse( R ) * R );
true
gap> RightInverse( R );
fail

# the inverse of a permutation matrix is two-sided
gap> M := CertainColumns( id, [ 2, 3, 1 ] );;
gap> L := LeftInverse( M );;
gap> IsOne( L * M ) and IsOne( M * L );
true
gap> HasRightInverse( M ) and IsIdenticalObj( RightInverse( M ), L );
true
gap> M := CertainRows( id, [ 2, 3, 1 ] );;
gap> R := RightInverse( M );;
gap> IsOne( R * M ) and IsOne( M * R );
true
gap> HasLeftInverse( M ) and IsIdenticalObj( LeftInverse( M ), R );
true

#
gap> STOP_TEST( "InverseOfSubidentityMatrix" );
