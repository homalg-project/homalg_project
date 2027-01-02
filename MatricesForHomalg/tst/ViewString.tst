gap> START_TEST( "ViewString" );

#
gap> LoadPackage( "MatricesForHomalg", false : OnlyNeeded );
true
gap> zz := HomalgRingOfIntegers( );;

# ViewString and String describe a matrix in the same way
gap> compare := function( M )
>      local str;
>      str := ViewString( M );
>      if str <> String( M ) then
>        Error( "ViewString and String differ" );
>      fi;
>      return str;
>    end;;
gap> compare( HomalgMatrix( [ 1, 2, 3, 4 ], 2, 2, zz ) );
"<A 2 x 2 matrix over an internal ring>"
gap> compare( HomalgZeroMatrix( 2, 3, zz ) );
"<An unevaluated 2 x 3 zero matrix over an internal ring>"
gap> compare( HomalgIdentityMatrix( 2, zz ) );
"<An unevaluated 2 x 2 identity matrix over an internal ring>"
gap> compare( HomalgInitialMatrix( 2, 3, zz ) );
"<An initial 2 x 3 matrix over an internal ring>"
gap> compare( HomalgVoidMatrix( 2, 3, zz ) );
"<A void 2 x 3 matrix over an internal ring>"
gap> compare( HomalgIdentityMatrix( 2, zz / 6 ) );
"<An unevaluated 2 x 2 identity matrix over a residue class ring>"
gap> M := HomalgMatrix( [ 0, 1, 1, 0 ], 2, 2, zz );;
gap> SetIsPermutationMatrix( M, true );
gap> compare( M );
"<A 2 x 2 permutation matrix over an internal ring>"

# ViewString follows what becomes known about the matrix
gap> M := HomalgMatrix( [ 1, 2, 3, 4 ], 2, 2, zz );;
gap> compare( M );
"<A 2 x 2 matrix over an internal ring>"
gap> IsZero( M );
false
gap> ViewString( M );
"<A non-zero 2 x 2 matrix over an internal ring>"

#
gap> STOP_TEST( "ViewString" );
