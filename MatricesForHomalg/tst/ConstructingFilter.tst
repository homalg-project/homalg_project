gap> START_TEST( "ConstructingFilter" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true

# construct a matrix from an example matrix
gap> zz := HomalgRingOfIntegers( );;
gap> M := HomalgMatrix( [ 1, 2, 3, 4 ], 2, 2, zz );;
gap> IsIdenticalObj( ConstructingFilter( M ), IsHomalgMatrix );
true
gap> L := [ [ 1, 2, 3 ], [ 4, 5, 6 ] ];;
gap> N := Matrix( L, M );
<A 2 x 3 mutable matrix over an internal ring>
gap> IsIdenticalObj( BaseDomain( N ), zz );
true
gap> N = HomalgMatrix( [ 1 .. 6 ], 2, 3, zz );
true
gap> N[1,1] := 7;;
gap> N = HomalgMatrix( [ 7, 2, 3, 4, 5, 6 ], 2, 3, zz );
true
gap> L;
[ [ 1, 2, 3 ], [ 4, 5, 6 ] ]
gap> L := [ 1 .. 6 ];;
gap> N := Matrix( L, 3, M );;
gap> N[2,3] := 7;;
gap> N = HomalgMatrix( [ 1, 2, 3, 4, 5, 7 ], 2, 3, zz );
true
gap> L;
[ 1 .. 6 ]
gap> N := ZeroMatrix( 2, 3, M );
<An initial 2 x 3 matrix over an internal ring>
gap> N[1,2] := 5;;
gap> N = HomalgMatrix( [ 0, 5, 0, 0, 0, 0 ], 2, 3, zz );
true
gap> N := IdentityMatrix( 2, M );
<An initial identity 2 x 2 matrix over an internal ring>
gap> N[1,2] := 5;;
gap> N = HomalgMatrix( [ 1, 5, 0, 1 ], 2, 2, zz );
true

# construct a matrix from the filter and the ring
gap> NewMatrix( IsHomalgMatrix, zz, 2, [ 1, 2, 3, 4 ] ) = M;
true
gap> Matrix( IsHomalgMatrix, zz, [ [ 1, 2 ], [ 3, 4 ] ] ) = M;
true
gap> IsZero( ZeroMatrix( IsHomalgMatrix, zz, 2, 3 ) );
true
gap> IsOne( IdentityMatrix( IsHomalgMatrix, zz, 3 ) );
true

# rows given as vector objects
gap> v := Vector( IsPlistVectorRep, Integers, [ 1, 2 ] );;
gap> w := Vector( IsPlistVectorRep, Integers, [ 3, 4 ] );;
gap> Matrix( [ v, w ], M ) = M;
true

# matrices without rows or without columns
gap> DimensionsMat( Matrix( [ ], 3, M ) );
[ 0, 3 ]
gap> DimensionsMat( Matrix( [ [ ], [ ] ], 0, M ) );
[ 2, 0 ]
gap> DimensionsMat( ZeroMatrix( 0, 3, M ) );
[ 0, 3 ]
gap> DimensionsMat( ZeroMatrix( 2, 0, M ) );
[ 2, 0 ]
gap> DimensionsMat( IdentityMatrix( 0, M ) );
[ 0, 0 ]

# wrong input
gap> NewMatrix( IsHomalgMatrix, Integers, 2, [ 1, 2, 3, 4 ] );
Error, the base domain must be a homalg ring

gap> NewMatrix( IsHomalgMatrix, zz, 3, [ 1, 2, 3, 4 ] );
Error, the length of the list must be a multiple of the number of columns

gap> NewMatrix( IsHomalgMatrix, zz, 2, [ [ 1, 2 ], [ 3 ] ] );
Error, the length of each row must be the number of columns

# generic methods for matrix objects in the GAP library
gap> One( M ) = HomalgIdentityMatrix( 2, zz );
true
gap> ExtractSubMatrix( M, [ 2, 1 ], [ 2 ] ) = HomalgMatrix( [ 4, 2 ], 2, 1, zz );
true
gap> x := Indeterminate( Integers, "x" );;
gap> CompanionMatrix( x^2 + 3 * x + 5, M ) = HomalgMatrix( [ 0, -5, 1, -3 ], 2, 2, zz );
true

# the inverse must be a matrix over the same ring
gap> Inverse( HomalgMatrix( [ 1, 2, 3, 4 ], 2, 2, zz ) );
fail
gap> Inverse( HomalgMatrix( [ 1, 2, 3, 4, 5, 6 ], 2, 3, zz ) );
Error, the matrix is not quadratic

gap> M := HomalgMatrix( [ 1, 2, 0, 1 ], 2, 2, zz );;
gap> Inverse( M ) = HomalgMatrix( [ 1, -2, 0, 1 ], 2, 2, zz );
true
gap> N := InverseMutable( M );;
gap> N[1,2] := 5;;
gap> Inverse( M ) = HomalgMatrix( [ 1, -2, 0, 1 ], 2, 2, zz );
true

# the ring determines the representation of the matrix
gap> R := zz / 6;;
gap> M := HomalgMatrix( [ 1, 2, 3, 4 ], 2, 2, zz ) * R;;
gap> IsIdenticalObj( ConstructingFilter( M ), IsHomalgMatrix );
true
gap> N := Matrix( [ [ M[1,1], M[1,2] ], [ M[2,1], M[2,2] ] ], M );;
gap> N = M;
true
gap> IsIdenticalObj( BaseDomain( N ), R );
true
gap> N[1,1] := One( R ) + One( R );;
gap> N = HomalgMatrix( [ 2, 2, 3, 4 ], 2, 2, zz ) * R;
true
gap> IsOne( IdentityMatrix( 2, M ) );
true
gap> M := HomalgMatrix( [ 1, 2, 0, 5 ], 2, 2, zz ) * R;;
gap> IsOne( M * Inverse( M ) );
true

#
gap> STOP_TEST( "ConstructingFilter" );
