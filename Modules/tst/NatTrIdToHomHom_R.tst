# SPDX-License-Identifier: GPL-2.0-or-later
# Modules: A homalg based package for the Abelian category of finitely presented modules over computable rings
#
# This file tests the natural map from a module to its double dual.
#
#@exec LoadPackage( "RingsForHomalg", false );
#@exec LoadPackage( "IO_ForHomalg", false );
gap> START_TEST( "NatTrIdToHomHom_R" );

#
gap> LoadPackage( "Modules", false );
true

# over a commutative ring, the left module presented by the transposed matrix
# must give the same answer as the right module
gap> compare := function( mat )
>   local right, left;
>   right := NatTrIdToHomHom_R( RightPresentation( mat ) );
>   left := NatTrIdToHomHom_R( LeftPresentation( Involution( mat ) ) );
>   return List( [ right, left ],
>                phi -> [ IsMorphism( phi ), IsMonomorphism( phi ), IsEpimorphism( phi ) ] );
> end;;

# the integers, without an external computer algebra system
gap> zz := HomalgRingOfIntegers( );;
gap> compare( HomalgMatrix( [ 2, 0 ], 2, 1, zz ) );
[ [ true, false, true ], [ true, false, true ] ]
gap> compare( HomalgMatrix( [ 2, 4 ], 2, 1, zz ) );
[ [ true, false, true ], [ true, false, true ] ]

#@if IsBound( TryLaunchCAS_IO_ForHomalg( HOMALG_IO_Singular ).stdout )
gap> HOMALG_IO.show_banners := false;;
gap> Q := HomalgFieldOfRationalsInSingular( ) * "x,y,z";;
gap> compare( HomalgMatrix( "[x,y,z,0]", 2, 2, Q ) );
[ [ true, false, true ], [ true, false, true ] ]
gap> compare( HomalgMatrix( "[x,y,0,z,0,x]", 3, 2, Q ) );
[ [ true, false, false ], [ true, false, false ] ]

# https://github.com/homalg-project/homalg_project/issues/200
gap> R := RingOfDerivations( Q, "Dx,Dy,Dz" );;
gap> A := HomalgMap( HomalgMatrix( "[x,y,z,Dx,Dy,Dz]", 2, 3, R ) );;
gap> NatTrIdToHomHom_R( Cokernel( Hom( A, R ) ) );
<The zero morphism of right modules>
#@fi

#
gap> STOP_TEST( "NatTrIdToHomHom_R" );
