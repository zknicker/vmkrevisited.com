class Debug
{
    function Debug()
    {
    } // End of the function
    static function Assert(inCheck, inMessage)
    {
        if (!inCheck)
        {
            var _loc1 = "ASSERT FAILED! ";
            if (inMessage != undefined)
            {
                _loc1 = _loc1 + inMessage;
            } // end if
            trace (_loc1);
        } // end if
    } // End of the function
} // End of Class
