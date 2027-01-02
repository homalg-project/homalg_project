# SPDX-License-Identifier: GPL-2.0-or-later
gap> START_TEST( "SpecialSubidentityMatrix.tst" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;

# an identity matrix with zero columns or zero rows added
gap> wide := HomalgMatrix( [ [ 0, 1, 0, 0 ], [ 0, 0, 1, 0 ] ], 2, 4, zz );;
gap> tall := HomalgMatrix( [ [ 0, 0 ], [ 1, 0 ], [ 0, 1 ], [ 0, 0 ] ], 4, 2, zz );;
gap> IsSpecialSubidentityMatrix( wide );
true
gap> IsSpecialSubidentityMatrix( tall );
true
gap> ZeroColumns( tall );
[  ]
gap> IsLeftInvertibleMatrix( tall );
true
gap> IsSpecialSubidentityMatrix( HomalgMatrix( [ 1, 0 ], 2, 1, zz ) );
true
gap> IsSpecialSubidentityMatrix( HomalgIdentityMatrix( 2, zz ) );
true

# gap between the nonzero rows or columns
gap> IsSpecialSubidentityMatrix( HomalgMatrix( [ 1, 0, 0,  0, 0, 1 ], 2, 3, zz ) );
false
gap> IsSpecialSubidentityMatrix( HomalgMatrix( [ 1, 0,  0, 0,  0, 1 ], 3, 2, zz ) );
false

# nonzero rows not equal to an identity matrix
gap> IsSpecialSubidentityMatrix( HomalgMatrix( [ 0, 1,  1, 0,  0, 0 ], 3, 2, zz ) );
false
gap> IsSpecialSubidentityMatrix( HomalgMatrix( [ 1, 0,  0, 1,  1, 1 ], 3, 2, zz ) );
false
gap> IsSpecialSubidentityMatrix( HomalgMatrix( [ 1, 0,  0, 0,  0, 0 ], 3, 2, zz ) );
false
gap> IsSpecialSubidentityMatrix( HomalgZeroMatrix( 3, 2, zz ) );
false

# reduction modulo such a matrix
gap> for B in [ wide, tall ] do
>      A := HomalgMatrix( [ 1 .. 3 * NumberColumns( B ) ], 3, NumberColumns( B ), zz );
>      T := HomalgVoidMatrix( zz );
>      M := DecideZeroRowsEffectively( A, B, T );
>      Print( NumberRows( T ), " x ", NumberColumns( T ), " ", M = A + T * B, "\n" );
>    od;
3 x 2 true
3 x 4 true
gap> for B in [ wide, tall ] do
>      A := HomalgMatrix( [ 1 .. 3 * NumberRows( B ) ], NumberRows( B ), 3, zz );
>      T := HomalgVoidMatrix( zz );
>      M := DecideZeroColumnsEffectively( A, B, T );
>      Print( NumberRows( T ), " x ", NumberColumns( T ), " ", M = A + B * T, "\n" );
>    od;
4 x 3 true
2 x 3 true

#
gap> STOP_TEST( "SpecialSubidentityMatrix.tst" );
