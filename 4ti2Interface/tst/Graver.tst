# SPDX-License-Identifier: GPL-2.0-or-later
# 4ti2Interface: A link to 4ti2
#
# Without signs, 4ti2Interface_graver_equalities must return the whole Graver
# basis, up to sign, and not just a basis of the kernel.
#
gap> LoadPackage( "4ti2Interface", false );
true

# 4ti2 returns one of v and -v, so normalize by adding the negatives
gap> graver := function( arg )
>      local basis;
>      basis := CallFuncList( 4ti2Interface_graver_equalities, arg );
>      return Union( basis, -basis );
>    end;;

# default
gap> graver( [ [ 1, 2, 1 ] ] );
[ [ -2, 1, 0 ], [ -1, 0, 1 ], [ -1, 1, -1 ], [ 0, -1, 2 ], [ 0, 1, -2 ], 
  [ 1, -1, 1 ], [ 1, 0, -1 ], [ 2, -1, 0 ] ]
gap> graver( [ [ 1, 2, 1 ] ] ) = graver( [ [ 1, 2, 1 ] ], [ 2, 2, 2 ] );
true

# explicit signs
gap> Set( 4ti2Interface_graver_equalities( [ [ 1, 1, -1 ] ], [ 1, 1, 1 ] ) );
[ [ 0, 1, 1 ], [ 1, 0, 1 ] ]
gap> Set( 4ti2Interface_graver_equalities( [ [ 1, 1, -1 ] ], [ 1, -1, 2 ] ) );
[ [ 0, -1, -1 ], [ 1, -1, 0 ], [ 1, 0, 1 ] ]
