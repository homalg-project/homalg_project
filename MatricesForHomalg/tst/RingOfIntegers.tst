gap> START_TEST( "RingOfIntegers" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true

# only a prime field can be extended
gap> HomalgRingOfIntegers( 6, 2 );
Error, GF( c^d ) requires a prime c and the package GaussForHomalg

#
gap> STOP_TEST( "RingOfIntegers" );
