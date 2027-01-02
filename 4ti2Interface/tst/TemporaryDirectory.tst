gap> START_TEST( "TemporaryDirectory" );

#
gap> LoadPackage( "4ti2Interface", false : OnlyNeeded );
true
gap> matrix := [ [ 1, 1, 1, 1 ], [ 0, 1, 2, 3 ] ];;
gap> eqs := [ [ 1, 1, -1 ] ];;

# all runs share one temporary directory
gap> 4ti2Interface_graver_equalities( eqs );;
gap> nr_dirs := Length( GAPInfo.DirectoriesTemporary );;
gap> 4ti2Interface_groebner_matrix( TransposedMat( matrix ) );;
gap> 4ti2Interface_hilbert_inequalities( matrix );;
gap> 4ti2Interface_hilbert_inequalities_in_positive_orthant( matrix );;
gap> 4ti2Interface_hilbert_equalities_in_positive_orthant( eqs );;
gap> 4ti2Interface_hilbert_equalities_and_inequalities( eqs, [ [ 1, 0, 0 ] ] );;
gap> 4ti2Interface_hilbert_equalities_and_inequalities_in_positive_orthant( eqs, [ [ 1, 0, 0 ] ] );;
gap> 4ti2Interface_zsolve_equalities_and_inequalities( eqs, [ 1 ], [ ], [ ] );;
gap> 4ti2Interface_zsolve_equalities_and_inequalities_in_positive_orthant( eqs, [ 1 ], [ ], [ ] );;
gap> 4ti2Interface_graver_equalities( eqs );;
gap> 4ti2Interface_graver_equalities_in_positive_orthant( eqs );;
gap> Length( GAPInfo.DirectoriesTemporary ) - nr_dirs;
0

# the .cost file of a previous run is not used
gap> groebner := Set( 4ti2Interface_groebner_matrix( TransposedMat( matrix ) ) );;
gap> groebner = Set( 4ti2Interface_groebner_matrix( TransposedMat( matrix ), [ 0, 1, 0, 0 ] ) );
false
gap> groebner = Set( 4ti2Interface_groebner_matrix( TransposedMat( matrix ) ) );
true

# the .sign file of a previous run is not used
gap> ineqs := [ [ 1, 1 ], [ 1, 2 ] ];;
gap> Set( 4ti2Interface_hilbert_inequalities( ineqs ) );
[ [ -1, 1 ], [ 2, -1 ] ]
gap> Set( 4ti2Interface_hilbert_inequalities_in_positive_orthant( ineqs ) );
[ [ 0, 1 ], [ 1, 0 ] ]

# the .zfree file of a previous run is not used
gap> 4ti2Interface_zsolve_equalities_and_inequalities( eqs, [ 1 ], [ ], [ ] )[ 3 ] = [ ];
false
gap> 4ti2Interface_zsolve_equalities_and_inequalities_in_positive_orthant( eqs, [ 1 ], [ ], [ ] )[ 3 ];
[  ]

# a forked process does not overwrite the files of its parent
gap> dir := Last( GAPInfo.DirectoriesTemporary );;
gap> result := ParDoByFork( [ function( )
>   4ti2Interface_graver_equalities( eqs );
>   return Last( GAPInfo.DirectoriesTemporary );
> end ], [ [ ] ], rec( TimeOut := rec( tv_sec := 60, tv_usec := 0 ) ) );;
gap> result[ 1 ] = dir;
false

#
gap> STOP_TEST( "TemporaryDirectory" );
