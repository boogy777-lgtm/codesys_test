(* R7-ST/1 declaration 0 — Служебная метка, не удалять / Do not remove *)
(*
    Implement the logic of the testcase in this method.
 
    Once the test has been started, this method will be called until
    a) the method returns ``TRUE``, which signals completion of the test,
        or
    b) the test is aborted.
 
    Once this method returns ``TRUE``, the output iErrorCode is evaluated: The value 0
    signals success, while all other values signal a failure of the test.
    To provide additional information about the test, set the global output sInfo
    of the base FB.
         
    **DO NOT CALL** the base implementation of this method ``SUPER^.Execute()``.
     
    :return: ``FALSE`` - execution is not finished, ```TRUE`` - execution is finished
*)
METHOD PROTECTED Execute : BOOL
VAR_OUTPUT
	iErrorCode	: INT;
END_VAR

(* R7-ST/1 implementation 0 — Служебная метка, не удалять / Do not remove *)
IF (FALSE) THEN // TODO condition to stimulate testee
     
    // TODO stimulate testee
     
    Execute := FALSE;   // signal test still running
 
ELSE
    // TODO check result with suitable assertions.
    TM.Assert_Bool_IsTrue(context := THIS^, actualValue := FALSE, wsErrorMsg := "Dummy test result - change the test implementation.");
     
    Execute := TRUE;    // mandatory: signal test completed
END_IF