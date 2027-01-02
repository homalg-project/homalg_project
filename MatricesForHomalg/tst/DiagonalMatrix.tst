gap> START_TEST( "DiagonalMatrix" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;
gap> R := zz / 6;;
gap> r := 5 / R;;

# diagonal matrices
gap> HomalgDiagonalMatrix( [ 1, 2 ], zz ) = HomalgMatrix( [ 1, 0, 0, 2 ], 2, 2, zz );
true
gap> HomalgDiagonalMatrix( [ 1, 2 ], 3, zz ) = HomalgMatrix( [ 1, 0, 0, 2, 0, 0 ], 3, 2, zz );
true
gap> HomalgDiagonalMatrix( [ 1, 2 ], 2, 3, zz ) = HomalgMatrix( [ 1, 0, 0, 0, 2, 0 ], 2, 3, zz );
true
gap> HomalgDiagonalMatrix( [ 1, 2 ], 1, 3, zz ) = HomalgMatrix( [ 1, 0, 0 ], 1, 3, zz );
true
gap> HomalgDiagonalMatrix( 2, zz ) = HomalgMatrix( [ 2 ], 1, 1, zz );
true
gap> HomalgDiagonalMatrix( 2, 1, 2, zz ) = HomalgMatrix( [ 2, 0 ], 1, 2, zz );
true
gap> DimensionsMat( HomalgDiagonalMatrix( [ ], zz ) );
[ 0, 0 ]
gap> DimensionsMat( HomalgDiagonalMatrix( [ ], 2, 3, zz ) );
[ 2, 3 ]
gap> DimensionsMat( HomalgDiagonalMatrix( [ 1, 2 ], 0, 3, zz ) );
[ 0, 3 ]

# the first diagonal entry may provide the ring
gap> M := HomalgDiagonalMatrix( [ r, 1 ], R );;
gap> HomalgDiagonalMatrix( [ r, 1 ] ) = M;
true
gap> DimensionsMat( HomalgDiagonalMatrix( [ r, 1 ], 3, 4 ) );
[ 3, 4 ]
gap> HomalgDiagonalMatrix( r ) = HomalgDiagonalMatrix( [ r ], R );
true

# malformed input
gap> HomalgDiagonalMatrix( [ 1, 2 ] );
Error, no homalg ring provided

gap> HomalgDiagonalMatrix( [ 1, 2 ], Integers );
Error, no homalg ring provided

gap> HomalgDiagonalMatrix( [ 1, 2 ], -1, zz );
Error, the dimensions must be at most two nonnegative integers
gap> HomalgDiagonalMatrix( [ 1, 2 ], 2, "3", zz );
Error, the dimensions must be at most two nonnegative integers
gap> HomalgDiagonalMatrix( [ r ], 1, 1, Integers );
Error, the dimensions must be at most two nonnegative integers
gap> HomalgDiagonalMatrix( [ 1, 2 ], 2, 2, 2, zz );
Error, the dimensions must be at most two nonnegative integers
gap> HomalgDiagonalMatrix( zz );
Error, the first argument must be a ring element or a list of ring elements
gap> HomalgDiagonalMatrix( "[ 1, 2 ]", zz );
Error, the first argument must be a ring element or a list of ring elements
gap> HomalgDiagonalMatrix( [ 1,, 2 ], zz );
Error, the first argument must be a ring element or a list of ring elements
gap> HomalgDiagonalMatrix( [ [ 1, 2 ], [ 3, 4 ] ], zz );
Error, the first argument must be a ring element or a list of ring elements
gap> HomalgDiagonalMatrix( [ M, M ], R );
Error, the first argument must be a ring element or a list of ring elements

# scalar matrices
gap> HomalgScalarMatrix( 2, 2, zz ) = HomalgMatrix( [ 2, 0, 0, 2 ], 2, 2, zz );
true
gap> HomalgScalarMatrix( r, 2 ) = HomalgScalarMatrix( r, 2, R );
true
gap> DimensionsMat( HomalgScalarMatrix( 2, 0, zz ) );
[ 0, 0 ]
gap> HomalgScalarMatrix( 2, 3 );
Error, no homalg ring provided

gap> HomalgScalarMatrix( r );
Error, the second argument must be a non-negative integer

gap> HomalgScalarMatrix( M, 2, R );
Error, the first argument must be a ring element

gap> HomalgScalarMatrix( r, 2, Integers );
Error, only a homalg ring may follow the second argument
gap> HomalgScalarMatrix( 2, 3, 4, zz );
Error, only a homalg ring may follow the second argument

#
gap> STOP_TEST( "DiagonalMatrix" );
