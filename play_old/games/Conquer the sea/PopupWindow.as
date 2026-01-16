class PopupWindow
{
    static var eater;
    function PopupWindow()
    {
    } // End of the function
    static function showWindow(wname)
    {
        PopupWindow.setModalBg();
        var _loc2 = _root.attachMovie(Constants.GetUIWindowString(wname), "popupWindow", PopupWindow.windowZ + 1);
        _loc2._x = Constants.stageWidth / 2;
        _loc2._y = Constants.stageHeight / 2;
    } // End of the function
    static function hideWindow()
    {
        PopupWindow.clearModalBg();
        _root.popupWindow.removeMovieClip();
    } // End of the function
    static function setModalBg()
    {
        eater = _root.attachMovie.createEmptyMovieClip("Modal Background", PopupWindow.windowZ);
        PopupWindow.eater.useHandCursor = false;
        PopupWindow.eater.onRollOver = function ()
        {
        };
        PopupWindow.eater.onRollOut = function ()
        {
        };
        PopupWindow.eater.onPress = function ()
        {
        };
        PopupWindow.eater.onDragOut = function ()
        {
        };
        PopupWindow.eater.onDragOver = function ()
        {
        };
        PopupWindow.eater.onRelease = function ()
        {
        };
        PopupWindow.eater.onReleaseOutside = function ()
        {
        };
        PopupWindow.eater.onKeyDown = function ()
        {
        };
        PopupWindow.eater.onKeyUp = function ()
        {
        };
        PopupWindow.eater.onMouseDown = function ()
        {
        };
        PopupWindow.eater.onMouseMove = function ()
        {
        };
        PopupWindow.eater.onMouseUp = function ()
        {
        };
        PopupWindow.eater.onPress = function ()
        {
        };
    } // End of the function
    static function clearModalBg()
    {
        PopupWindow.eater.removeMovieClip();
    } // End of the function
    static var windowZ = 10;
} // End of Class
