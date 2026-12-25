gap> START_TEST( "MutableMatrices" );

#
gap> LoadPackage( "GaussForHomalg", false );
true

# matrices over finite fields are stored as sparse matrices of the Gauss package
gap> R := HomalgRingOfIntegers( 5 );;
gap> M := HomalgInitialMatrix( 2, 2, R );;
gap> M[1,2] := One( R );;
gap> MakeImmutable( M );;
gap> IsMutable( M );
false
gap> M[1,2] = One( R );
true
gap> IsZero( M );
false

#
gap> STOP_TEST( "MutableMatrices" );
