(* R7-ST/1 declaration 0 — Служебная метка, не удалять / Do not remove *)
(*
    Overwrite this method, if any preparations need done before the first call to ``Execute()``.   
    This optional method ``Setup()`` is called once before the test is started.
     
    The return value is ignored. Its sole purpose is to satisfy the compiler.
     
    When overwritten, it is **NOT REQUIRED** to call the base implementation ``SUPER^.Setup()``,
    as the base implementation is empty.
 *)
METHOD PROTECTED Setup : BOOL

(* R7-ST/1 implementation 0 — Служебная метка, не удалять / Do not remove *)
// TODO Initialize the testee and test