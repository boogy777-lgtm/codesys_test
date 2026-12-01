(* R7-ST/1 declaration 0 — Служебная метка, не удалять / Do not remove *)
(*
    This is the recommended way to implement a single test case.
 
    The template ``TM.Testcase`` provides an easy to use pattern for a single test case.
    It consists of a set of methods and outputs to carry out test specific tasks. When the test is
    run, the POU's methods will be called in the following sequence:
    - ``Setup()`` (optional, called once) offers the possiblity to prepare testee and test.
    - ``Execute()`` (mandatory, called in the loop) is designed to stimulate the testee and check it's results. The method
      gets called, until it returns  ``TRUE``. The methods's VAR_OUTPUT ``iErrorCode`` is used to report
      success (0) or failure (<>0). The POU's VAR_OUTPUT ``sInfo`` is used to include textual details in the test report.
    - ``Teardown()`` (optional, called once) offers the possibility to clean up testee and reset the test after it
      finished.
     
    As the template implements the behaviour ``CBM.ETrigA``, it can be aborted. In that case the method
    ``Abort()`` will be called repeatedly, until it returns TRUE. This offers the possibility to clean up
    a running test in any state.
*)
{attribute 'test'}
{attribute 'testcasetimeout':='15000'}
FUNCTION_BLOCK TestCase EXTENDS TM.Testcase
VAR_INPUT
END_VAR
VAR_OUTPUT
END_VAR
VAR
END_VAR
(* R7-ST/1 implementation 0 — Служебная метка, не удалять / Do not remove *)
SUPER^();   // mandatory - don't change