# SPDX-License-Identifier: GPL-2.0-or-later
# 4ti2Interface: A link to 4ti2
#
# This file tests which signs of the variables are allowed, as documented.
#
gap> LoadPackage( "4ti2Interface", false );
true

# hilbert: x >= 0 is not assumed, and the free part is omitted
gap> eqs := [ [ 1, 1, -1 ] ];; ineqs := [ [ 1, 0, 0 ] ];;
gap> 4ti2Interface_hilbert_equalities_and_inequalities( eqs, ineqs );
[ [ 1, 0, 1 ] ]
gap> 4ti2Interface_hilbert_equalities_and_inequalities_in_positive_orthant(
>      eqs, ineqs );
[ [ 1, 0, 1 ] ]

# hilbert: x >= 0 given by inequalities
gap> Set( 4ti2Interface_hilbert_equalities_and_inequalities(
>      eqs, Concatenation( ineqs, IdentityMat( 3 ) ) ) );
[ [ 0, 1, 1 ], [ 1, 0, 1 ] ]

# 4ti2 returns one of v and -v, so normalize by adding the negatives
gap> symmetric := basis -> Union( basis, -basis );;

# graver: the default is only a basis of the lattice
gap> eqs := [ [ 1, 2, 1 ] ];;
gap> Length( 4ti2Interface_graver_equalities( eqs ) );
2
gap> symmetric( 4ti2Interface_graver_equalities( eqs, [ 2, 2, 2 ] ) );
[ [ -2, 1, 0 ], [ -1, 0, 1 ], [ -1, 1, -1 ], [ 0, -1, 2 ], [ 0, 1, -2 ], 
  [ 1, -1, 1 ], [ 1, 0, -1 ], [ 2, -1, 0 ] ]
gap> symmetric( 4ti2Interface_graver_equalities_in_positive_orthant( eqs ) )
>      = symmetric( 4ti2Interface_graver_equalities( eqs, [ 2, 2, 2 ] ) );
true

# graver: x >= 0 given by signs
gap> Set( 4ti2Interface_graver_equalities( [ [ 1, 1, -1 ] ], [ 1, 1, 1 ] ) );
[ [ 0, 1, 1 ], [ 1, 0, 1 ] ]
