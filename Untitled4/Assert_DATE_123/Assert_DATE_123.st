(* R7-ST/1 declaration 0 — Служебная метка, не удалять / Do not remove *)
(* 
    This pattern is suitable for implementing an assertion for cutom datatypes and custom assertion types. 
     
    Before the actual assertion logic is executed, it has to be checked if a previous assertion failed by calling ``context.HasError()``.
    In this case ``xError`` is already ``TRUE`` and the execution of this assertion has to be skipped. This has to be done to ensure 
    that the first failed assertion is reported. 
    If all previous assertions passed, the check of the current assertion can be executed. To prevent the user from getting a false 
    positive result, the initial value of ``eAssertionResult`` has to be set to ``TM.ASSERTION_RESULT.ASSERTION_FAILED``. Only if the 
    check of this assertion passes, the value has to be changed to ``TM.ASSERTION_RESULT.OK``. 
    If the assertion fails, a suitable error message has to be created. 
    The last statement of the assertion logic has to be a call of ``context.HandleAssertResult``, so that the user does not have to 
    set the error outputs.
    Finally an assertion should always return if it has passed successfully, which is only the case if ``eAssertionResult = TM.ASSERTION_RESULT.OK`` holds.
*)
FUNCTION Assert_DATE_123 : BOOL
VAR_INPUT
	// | The instance of the test function block calling this function.
	// | This instance can be provided by using ``THIS^``.
	context : TM.IBaseIecUnitTest;
	
	// The expected value
	referenceValue : DATE;
	
	// The value to check
	actualValue : DATE;
	
	// | A custom error message, that is added to the error message of the assertion itself.
	// | If this parameter is used, it is recommended to adapt the value of the library parameter |TM.Constants.WSTRING_LENGTH|.
	wsErrorMsg : WSTRING(TM.Constants.WSTRING_LENGTH) := "";
END_VAR
VAR
	eAssertionResult : TM.ASSERTION_RESULT := TM.ASSERTION_RESULT.ASSERTION_FAILED;
	wsAssertError : WSTRING(TM.Constants.WSTRING_LENGTH) := "";
END_VAR
(* R7-ST/1 implementation 0 — Служебная метка, не удалять / Do not remove *)
{warning 'Adapt the implementation to match the specified assertion type'}
IF NOT context.HasError() THEN   // mandatory - don't change
	IF referenceValue = actualValue THEN
		eAssertionResult := TM.ASSERTION_RESULT.OK;
	ELSE
		wsAssertError := TM.WCONCAT("Assertion failed, because the reference value and the actual value are not equal. ", wsErrorMsg);
	END_IF
	
	context.HandleAssertResult(eAssertion_Result := eAssertionResult, wsErrorMsg := wsAssertError);   // mandatory - don't change
END_IF

Assert_DATE_123 := eAssertionResult = TM.ASSERTION_RESULT.OK;