gap> START_TEST( "MatrixDimensions" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;

# zero matrices and identity matrices
gap> HomalgIdentityMatrix( 2, 2, zz ) = HomalgIdentityMatrix( 2, zz );
true
gap> HomalgInitialIdentityMatrix( 2, 2, zz ) = HomalgInitialIdentityMatrix( 2, zz );
true
gap> HomalgIdentityMatrix( 2, 3, zz );
Error, an identity matrix must have as many rows as columns
gap> HomalgInitialIdentityMatrix( 2, 3, zz );
Error, an identity matrix must have as many rows as columns
gap> HomalgIdentityMatrix( -1, zz );
Error, the numbers of rows and columns must be nonnegative integers
gap> HomalgInitialIdentityMatrix( "2", zz );
Error, the numbers of rows and columns must be nonnegative integers
gap> HomalgZeroMatrix( -1, 2, zz );
Error, the numbers of rows and columns must be nonnegative integers
gap> HomalgInitialMatrix( 2, 1/2, zz );
Error, the numbers of rows and columns must be nonnegative integers
gap> HomalgZeroMatrix( 2, 2, 2, zz );
Error, more than two dimensions provided

# dimensions may be unknown at first
gap> M := HomalgZeroMatrix( 2, zz );
<An unevaluated 2 x ? zero matrix over an internal ring>
gap> SetNumberColumns( M, 2 );
gap> M = HomalgZeroMatrix( 2, 2, zz );
true
gap> M := HomalgVoidMatrix( "unknown_number_of_rows", 3, zz );
<A void ? x 3 matrix over an internal ring>

#
gap> STOP_TEST( "MatrixDimensions" );
