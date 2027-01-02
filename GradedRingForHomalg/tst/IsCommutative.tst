# SPDX-License-Identifier: GPL-2.0-or-later
# GradedRingForHomalg: Endow Commutative Rings with an Abelian Grading
#
# This file tests that graded rings know whether they are commutative.
#
#@exec LoadPackage( "RingsForHomalg", false );
#@exec LoadPackage( "IO_ForHomalg", false );
gap> START_TEST( "IsCommutative" );

#
gap> LoadPackage( "GradedRingForHomalg", false );
true

# the integers, without an external computer algebra system
gap> IsCommutative( GradedRing( HomalgRingOfIntegers( ) ) );
true

#@if IsBound( TryLaunchCAS_IO_ForHomalg( HOMALG_IO_Singular ).stdout )
gap> HOMALG_IO.show_banners := false;;
gap> R := HomalgFieldOfRationalsInSingular( ) * "x,y,z";;
gap> IsCommutative( GradedRing( R ) );
true

# https://github.com/homalg-project/homalg_project/issues/191
gap> A := KoszulDualRing( R );;
gap> IsCommutative( A );
false
gap> IsCommutative( GradedRing( A ) );
false
gap> IsCommutative( GradedRing( RingOfDerivations( R, "Dx,Dy,Dz" ) ) );
false
#@fi

#
gap> STOP_TEST( "IsCommutative" );
