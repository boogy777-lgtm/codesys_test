(* R7-ST/1 declaration 0 — Служебная метка, не удалять / Do not remove *)
(*
    Overwrite this method, to implement necessary teardown actions
    after the test is finished. For example reset additional outputs defined
    by your implementation.
     
    ``Teardown()`` is called once after the test is reset.
     
    The return value is ignored. Its sole purpose is to satisfy the compiler.
     
    When overwritten, it is **NOT REQUIRED** to call the base implementation ``SUPER^.Teardown()``,
    as the base implementation is empty.   
 *)
METHOD PROTECTED Teardown : BOOL

(* R7-ST/1 implementation 0 — Служебная метка, не удалять / Do not remove *)
// TODO Clean up testee and test after test case finished