(* TEST
 ocamlrunparam += ",c=1";
 {
   bytecode;
 }{
   native;
 }
*)

(* With OCAMLRUNPARAM=c, the runtime frees every block of its internal
   allocation pool when the program exits (caml_stat_destroy_pool). This test
   only needs to exit normally: on Windows, freeing a pool block that was not
   allocated with _aligned_malloc corrupted the heap during that cleanup, so
   the program crashed after printing its output. *)

let () =
  let words = List.init 100 (fun i -> String.make (i mod 10) 'x') in
  Printf.printf "%d words\n" (List.length words)
