# SPDX-License-Identifier: GPL-2.0-or-later
# LocalizeRingForHomalg: A Package for Localization of Polynomial Rings
#
# This file tests matrices over local rings whose entries have denominators.
#
gap> START_TEST( "LocalMatrices" );

#
gap> LoadPackage( "RingsForHomalg", false );
true
gap> LoadPackage( "IO_ForHomalg", false );
true
gap> LoadPackage( "LocalizeRingForHomalg", false );
true
gap> HOMALG_IO.show_banners := false;;
gap> entries := function( M )
>   return List( [ 1 .. NumberRows( M ) ], i ->
>                List( [ 1 .. NumberColumns( M ) ], j -> String( M[i,j] ) ) );
> end;;

# the integers localized at 2, without an external computer algebra system
gap> zz := HomalgRingOfIntegers( );;
gap> R := LocalizeAt( zz, [ 2 ] );;
gap> a := HomalgLocalRingElement( 1, 3, R );;
gap> b := HomalgLocalRingElement( 2, 15, R );;
gap> M := HomalgMatrix( [ a, One( R ), Zero( R ), b ], 2, 2, R );;
gap> entries( M );
[ [ "1/3", "1" ], [ "0", "2/15" ] ]
gap> Numerator( M ) = HomalgMatrix( [ 5, 15, 0, 2 ], 2, 2, zz );
true
gap> Denominator( M );
15
gap> M := HomalgInitialMatrix( 2, 2, R );;
gap> M[1,2] := a;;
gap> entries( M );
[ [ "0", "1/3" ], [ "0", "0" ] ]
gap> AddToMatElm( M, 1, 2, b, R );
gap> entries( M );
[ [ "0", "7/15" ], [ "0", "0" ] ]
gap> CreateHomalgMatrixFromList( [ ], R );
Error, the given list of matrix entries is empty

gap> CreateHomalgMatrixFromList( [ ], 0, 3, R ) = HomalgZeroMatrix( 0, 3, R );
true
gap> CreateHomalgMatrixFromList( [ ], 2, 3, R ) = HomalgZeroMatrix( 2, 3, R );
true

# a polynomial ring localized at the origin
gap> Q := HomalgFieldOfRationalsInSingular( ) * "x,y";;
gap> R := LocalizeAtZero( Q );;
gap> x := "x" / R;;
gap> IsList( x );
false
gap> entries( HomalgMatrix( [ x, One( R ), Zero( R ), x ], 2, 2, R ) );
[ [ "x", "1" ], [ "0", "x" ] ]
gap> a := HomalgLocalRingElement( "x", "y+1", R );;
gap> b := HomalgLocalRingElement( "y", "x+1", R );;
gap> entries( HomalgMatrix( [ a, One( R ), Zero( R ), b ], 2, 2, R ) );
[ [ "x/(y+1)", "1" ], [ "0", "y/(x+1)" ] ]
gap> entries( HomalgMatrix( [ [ a, 1, a ], [ 0, b, a ] ], 2, 3, R ) );
[ [ "x/(y+1)", "1", "x/(y+1)" ], [ "0", "y/(x+1)", "x/(y+1)" ] ]
gap> entries( HomalgMatrix( [ [ a, b ] ], R ) );
[ [ "x/(y+1)", "y/(x+1)" ] ]
gap> entries( HomalgMatrix( [ a, b ], R ) );
[ [ "x/(y+1)" ], [ "y/(x+1)" ] ]
gap> M := HomalgInitialMatrix( 2, 2, R );;
gap> M[1,1] := a;;
gap> M[2,2] := b;;
gap> entries( M );
[ [ "x/(y+1)", "0" ], [ "0", "y/(x+1)" ] ]

# the same with Mora's algorithm
gap> R := LocalizePolynomialRingAtZeroWithMora( Q );;
gap> a := HomalgLocalRingElement( "x", "y+1", R );;
gap> b := HomalgLocalRingElement( "y", "x+1", R );;
gap> entries( HomalgMatrix( [ a, One( R ), Zero( R ), b ], 2, 2, R ) );
[ [ "x/(1+y)", "1" ], [ "0", "y/(1+x)" ] ]
gap> entries( HomalgMatrix( [ [ a, b ] ], R ) );
[ [ "x/(1+y)", "y/(1+x)" ] ]
gap> entries( HomalgMatrix( [ a ], 1, 1, R ) );
[ [ "x/(1+y)" ] ]
gap> M := HomalgInitialMatrix( 2, 2, R );;
gap> M[1,2] := a;;
gap> entries( M );
[ [ "0", "x/(1+y)" ], [ "0", "0" ] ]

#
gap> STOP_TEST( "LocalMatrices" );
