gap> START_TEST( "RightDivide" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;

# dividing by a matrix whose missing inverse was already computed
gap> B := HomalgMatrix( [ 2, 0 ], 2, 1, zz );;
gap> LeftInverse( B );
fail
gap> A := HomalgMatrix( [ 4 ], 1, 1, zz );;
gap> RightDivide( A, B ) * B = A;
true
gap> RightDivide( HomalgMatrix( [ 3 ], 1, 1, zz ), B );
fail
gap> B := HomalgMatrix( [ 2, 0 ], 1, 2, zz );;
gap> RightInverse( B );
fail
gap> B * LeftDivide( B, A ) = A;
true
gap> LeftDivide( B, HomalgMatrix( [ 3 ], 1, 1, zz ) );
fail

# dividing by a matrix whose inverse was already computed
gap> B := HomalgMatrix( [ 2, 3 ], 2, 1, zz );;
gap> IsHomalgMatrix( LeftInverse( B ) );
true
gap> RightDivide( A, B ) * B = A;
true
gap> B := HomalgMatrix( [ 2, 3 ], 1, 2, zz );;
gap> IsHomalgMatrix( RightInverse( B ) );
true
gap> B * LeftDivide( B, A ) = A;
true

#
gap> STOP_TEST( "RightDivide" );
