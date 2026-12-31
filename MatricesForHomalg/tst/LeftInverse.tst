gap> START_TEST( "LeftInverse" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;

# the shape of the matrix rules out an inverse
gap> LeftInverse( HomalgMatrix( [ 1, 2 ], 1, 2, zz ) );
fail
gap> RightInverse( HomalgMatrix( [ 1, 2 ], 2, 1, zz ) );
fail

# the entries of the matrix rule out an inverse
gap> LeftInverse( HomalgMatrix( [ 2, 4 ], 2, 1, zz ) );
fail
gap> RightInverse( HomalgMatrix( [ 2, 4 ], 1, 2, zz ) );
fail

# the matrix is known to be zero
gap> LeftInverse( HomalgZeroMatrix( 2, 2, zz ) );
fail
gap> RightInverse( HomalgZeroMatrix( 2, 2, zz ) );
fail
gap> LeftInverse( HomalgZeroMatrix( 2, 1, zz ) );
fail
gap> RightInverse( HomalgZeroMatrix( 1, 2, zz ) );
fail
gap> Inverse( HomalgZeroMatrix( 2, 2, zz ) );
fail

# empty matrices
gap> LeftInverse( HomalgZeroMatrix( 2, 0, zz ) );
<An unevaluated 0 x 2 zero matrix over an internal ring>
gap> RightInverse( HomalgZeroMatrix( 0, 2, zz ) );
<An unevaluated 2 x 0 zero matrix over an internal ring>
gap> LeftInverse( HomalgZeroMatrix( 0, 2, zz ) );
fail
gap> RightInverse( HomalgZeroMatrix( 2, 0, zz ) );
fail

# an inverse exists
gap> M := HomalgMatrix( [ 2, 3 ], 2, 1, zz );;
gap> IsOne( LeftInverse( M ) * M );
true
gap> M := HomalgMatrix( [ 2, 3 ], 1, 2, zz );;
gap> IsOne( M * RightInverse( M ) );
true

#
gap> STOP_TEST( "LeftInverse" );
