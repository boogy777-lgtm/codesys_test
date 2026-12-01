(* R7-ST/1 declaration 0 — Служебная метка, не удалять / Do not remove *)
(*
    Overwrite this method, to perform cleanup actions when the test is to be aborted
    and return ``TRUE``, once you are finished.
     
    ``Abort()`` gets called to abort the current test. It is called repeatedly until it
    returns ``TRUE``.
     
    **DO NOT CALL** the base implementation ``SUPER^.Abort``, as this will simply return ``TRUE``.
     
    :return: ``FALSE`` - abort not finished, ```TRUE`` - abort finished
 *)
METHOD PROTECTED Abort : BOOL

(* R7-ST/1 implementation 0 — Служебная метка, не удалять / Do not remove *)
// TODO Abort and clean up the running testee and test
 
Abort := TRUE;  // mandatory: signal abort completed