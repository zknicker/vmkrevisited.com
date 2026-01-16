class WorldItem extends MovieClip
{
    var x, y, z, _yscale, _xscale, iNumber, iOrder, iType, gotoAndStop, symbol;
    function WorldItem()
    {
        super();
    } // End of the function
    static function createItem(target, x, y, z, scale, depth, iNumber, iOrder)
    {
        var _loc1 = (WorldItem)(target.attachMovie("WorldItemSymbol", "WorldItemSymbol" + depth, depth));
        _loc1.init(x, y, z, scale, iNumber, iOrder);
        return (_loc1);
    } // End of the function
    function init(x, y, z, scale, iNumber, iOrder)
    {
        this.x = x;
        this.y = y;
        this.z = z;
        _xscale = _yscale = scale;
        this.iNumber = iNumber;
        this.iOrder = iOrder;
        iType = Constants.worldItemsType[iNumber];
        if (Constants.GetItemType(iType) != "itemType_Collision" && Constants.GetItemType(iType) != "itemType_Collect")
        {
            underWater = false;
        } // end if
        this.gotoAndStop(iNumber + 1);
    } // End of the function
    function popUp()
    {
        underWater = false;
        symbol.gotoAndPlay(2);
    } // End of the function
    var debugText = "";
    var underWater = true;
    static var lengthProp = 8;
} // End of Class
