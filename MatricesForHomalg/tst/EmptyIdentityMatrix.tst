gap> START_TEST( "EmptyIdentityMatrix" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;

# an empty identity matrix is also a zero matrix, see issue #277
gap> id := HomalgIdentityMatrix( 0, zz );
<An unevaluated 0 x 0 identity matrix over an internal ring>
gap> IsZero( id );
true
gap> level := InfoLevel( InfoWarning );;
gap> SetInfoLevel( InfoWarning, 0 );
gap> Eval( id );
<A hull for a homalg internal matrix>
gap> id = HomalgZeroMatrix( 0, 0, zz );
true
gap> Eval( HomalgIdentityMatrix( 0, zz / 6 ) );
<An unevaluated 0 x 0 identity matrix over an internal ring>
gap> SetInfoLevel( InfoWarning, level );

# the methods for identity and for zero matrices both apply,
# so the former must work no matter which one GAP tries first
gap> id := HomalgIdentityMatrix( 0, zz );;
gap> method := First( MethodsOperation( Eval, 1 ), m -> EndsWith( m.info, "(IsOne)" ) );;
gap> IsIdenticalObj( method.func( id ), TRY_NEXT_METHOD );
true

#
gap> STOP_TEST( "EmptyIdentityMatrix" );
