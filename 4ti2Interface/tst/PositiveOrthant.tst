# SPDX-License-Identifier: GPL-2.0-or-later
# 4ti2Interface: A link to 4ti2
#
# The functions for the positive orthant must only return vectors with
# nonnegative entries.
#
gap> LoadPackage( "4ti2Interface", false );
true

# equalities and inequalities
gap> Set( 4ti2Interface_hilbert_equalities_and_inequalities_in_positive_orthant(
>      [ [ 1, 1, -1 ] ], [ [ 1, 0, 0 ] ] ) );
[ [ 0, 1, 1 ], [ 1, 0, 1 ] ]
gap> Set( 4ti2Interface_hilbert_equalities_and_inequalities_in_positive_orthant(
>      [ ], [ [ 1, -1 ] ] ) );
[ [ 1, 0 ], [ 1, 1 ] ]
gap> Set( 4ti2Interface_hilbert_equalities_and_inequalities_in_positive_orthant(
>      [ [ 1, 1, -1 ] ], [ ] ) );
[ [ 0, 1, 1 ], [ 1, 0, 1 ] ]

# Graver basis
gap> Set( 4ti2Interface_graver_equalities_in_positive_orthant(
>      [ [ 1, 1, -1 ] ] ) );
[ [ 0, 1, 1 ], [ 1, 0, 1 ] ]
gap> Set( 4ti2Interface_graver_equalities_in_positive_orthant(
>      [ [ 1, 2, -3 ] ] ) );
[ [ 0, 3, 2 ], [ 1, 1, 1 ], [ 3, 0, 1 ] ]
