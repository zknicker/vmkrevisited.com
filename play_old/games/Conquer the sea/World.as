class World extends MovieClip
{
    var worldItems, createEmptyMovieClip, worldItemsClip, attachMovie, shipClip, cloudsClip, lightningClip, chestClip, sinY, cosY, getInstanceAtDepth;
    static var __set__G, minimapClip, __get__G;
    function World()
    {
        super();
        World.__set__G(this);
        worldItems = new Array();
        worldItemsClip = this.createEmptyMovieClip("worldItemsClip", 1);
        shipClip = this.attachMovie("ShipSymbol", "ship", 3, {_x: 0, _y: shipDistY});
        cloudsClip = this.createEmptyMovieClip("clouds", 0);
        lightningClip = this.attachMovie("lightning", "lightning", 4);
        function onEnterFrame()
        {
            if (!stickyNav)
            {
                var _loc4 = Key.isDown(39);
                var _loc5 = Key.isDown(37);
                if (_loc4 || _loc5)
                {
                    currentTurnSpeed = currentTurnSpeed - _loc4 * turnSpeed;
                    currentTurnSpeed = currentTurnSpeed + _loc5 * turnSpeed;
                    if (currentTurnSpeed > maxSpeed)
                    {
                        currentTurnSpeed = maxSpeed;
                    } // end if
                    if (currentTurnSpeed < -maxSpeed)
                    {
                        currentTurnSpeed = -maxSpeed;
                    } // end if
                    transX = currentTurnSpeed;
                }
                else
                {
                    currentTurnSpeed = currentTurnSpeed * turnInertia;
                    transX = currentTurnSpeed;
                } // end else if
                var _loc3 = _root._xmouse - Constants.stageWidth / 2;
                if (Math.abs(_loc3) > 30 && _root._ymouse > Constants.stageHeight / 2 - 40)
                {
                    if (_loc3 > 0)
                    {
                        _loc4 = true;
                    }
                    else
                    {
                        _loc5 = true;
                    } // end else if
                    currentTurnSpeed = -maxSpeed * (_loc3 / (Constants.stageWidth / 2));
                    transX = currentTurnSpeed;
                } // end if
                if (tX >= World.CORRIDORWIDTH)
                {
                    trace ("keeping withing the corridor...");
                    if (!_loc4)
                    {
                        transX = 0;
                    } // end if
                } // end if
                if (tX <= -World.CORRIDORWIDTH)
                {
                    trace ("keeping withing the corridor...");
                    if (!_loc5)
                    {
                        transX = 0;
                    } // end if
                } // end if
            }
            else
            {
                _loc3 = _root._xmouse - Constants.stageWidth / 2;
                if (_loc3 > Constants.stageWidth / 2 - World.SHIPEDGEBORDER)
                {
                    _loc3 = Constants.stageWidth / 2 - World.SHIPEDGEBORDER;
                } // end if
                if (_loc3 < -Constants.stageWidth / 2 + World.SHIPEDGEBORDER)
                {
                    _loc3 = -Constants.stageWidth / 2 + World.SHIPEDGEBORDER;
                } // end if
                transX = ShipPosition - _loc3;
                ShipPosition = _loc3;
                shipClip._x = ShipPosition;
            } // end else if
            if (GameState.__get__CurrentState() == Constants.__get__GameState_Playing() && GameState.Lifes > 0)
            {
                this.update();
            } // end if
        } // End of the function
        trace ("World initialized...");
    } // End of the function
    function update()
    {
        this.updateClouds(!m_Initialized);
        this.updateLightning();
        if (Constants.totalMapDistance <= GameState.Distance && GameState.Lifes > 0)
        {
            trace ("WIN !!!");
            shipClip._alpha = 0;
            GameState.HandleEvent(Constants.__get__GameEvent_Win());
        } // end if
        if (Constants.totalMapDistance - 80 < GameState.Distance)
        {
            trace ("open chest");
            chestClip.symbol.chest.Open();
        } // end if
        var _loc3 = false;
        if (GameState.Distance == Constants.mapDistance[0] + 1 * World.worldSpeed)
        {
            GameState.CurrentMap = 1;
            this.addItem(40, 0, World.HIDEDIST, Constants.__get__itemName_PurpleMountainLayer1());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[0] + 20 * World.worldSpeed)
        {
            this.addItem(180, 0, World.HIDEDIST, Constants.__get__itemName_PurpleMountainLayer2());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[1] + 1 * World.worldSpeed)
        {
            GameState.CurrentMap = 2;
            this.addItem(-40, 0, World.HIDEDIST, Constants.__get__itemName_ShipWreckIsleSign());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[1] + 25 * World.worldSpeed)
        {
            this.addItem(-100, 0, World.HIDEDIST, Constants.__get__itemName_ShipWreck());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[1] + 29 * World.worldSpeed)
        {
            this.addItem(-120, 0, World.HIDEDIST, Constants.__get__itemName_ShipWreckIsle());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[2] + 1 * World.worldSpeed)
        {
            GameState.CurrentMap = 3;
            this.addItem(150, 0, World.HIDEDIST, Constants.__get__itemName_SandLandLayerSign());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[2] + 25 * World.worldSpeed)
        {
            this.addItem(220, 0, World.HIDEDIST, Constants.__get__itemName_SandLandLayer2());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[2] + 30 * World.worldSpeed)
        {
            this.addItem(220, 0, World.HIDEDIST, Constants.__get__itemName_SandLandLayer1());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[3] + 1 * World.worldSpeed)
        {
            GameState.CurrentMap = 4;
            itemsDensity = itemsDensity + 2.000000E-001;
            this.addItem(150, 0, World.HIDEDIST, Constants.__get__itemName_GordeSign());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[3] + 19 * World.worldSpeed)
        {
            this.addItem(260, 0, World.HIDEDIST, Constants.__get__itemName_Gorde2());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[3] + 20 * World.worldSpeed)
        {
            this.addItem(-260, 0, World.HIDEDIST, Constants.__get__itemName_Gorde1());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[4] - 1 * World.worldSpeed)
        {
            GameState.CurrentMap = 5;
            this.addItem(-170, 0, World.HIDEDIST, Constants.__get__itemName_Net1());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[4] + 2 * World.worldSpeed)
        {
            this.addItem(110, 0, World.HIDEDIST, Constants.__get__itemName_Net2());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[4] - 20 * World.worldSpeed)
        {
            this.addItem(80, 0, World.HIDEDIST, Constants.__get__itemName_CoveSign());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[4] + 12 * World.worldSpeed)
        {
            this.addItem(-280, 0, World.HIDEDIST, Constants.__get__itemName_Cove2());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[4] + 23 * World.worldSpeed)
        {
            this.addItem(240, 0, World.HIDEDIST, Constants.__get__itemName_Cove3());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[4] + 30 * World.worldSpeed)
        {
            this.addItem(0, 0, World.HIDEDIST, Constants.__get__itemName_Cove4());
            _loc3 = true;
        } // end if
        if (GameState.Distance == Constants.mapDistance[4] + 90 * World.worldSpeed)
        {
            this.addItem(0, 0, World.HIDEDIST, Constants.__get__itemName_Cove1());
            _loc3 = true;
        } // end if
        if (!m_Initialized)
        {
            for (var _loc2 = 200; _loc2 < World.HIDEDIST; _loc2 = _loc2 + currentWorldSpeed)
            {
                if (Math.random() < itemsDensity)
                {
                    this.addItem(Math.random() * 4 * World.CORRIDORWIDTH - World.CORRIDORWIDTH * 2, 0, _loc2, this.pickRandomItem(GameState.CurrentMap));
                } // end if
            } // end of for
            m_Initialized = true;
        }
        else if (Math.random() < itemsDensity && !_loc3 && GameState.Distance + 1000 < Constants.totalMapDistance)
        {
            this.addItem(Math.random() * 4 * World.CORRIDORWIDTH - World.CORRIDORWIDTH * 2, 0, World.HIDEDIST, this.pickRandomItem(GameState.CurrentMap));
        } // end else if
        shipClip.shipSymbol._rotation = -6 * currentTurnSpeed;
        this.moveItems();
    } // End of the function
    function init()
    {
        this.setGameLevel();
    } // End of the function
    function setGameLevel()
    {
        if (GameState.Level == 3)
        {
            itemsDensity = defaultItemsDensityHigh;
            worldSpeed = World.worldSpeedFast;
        } // end if
        if (GameState.Level == 2)
        {
            itemsDensity = defaultItemsDensityHigh;
            worldSpeed = World.worldSpeedSlow;
        } // end if
        if (GameState.Level == 1)
        {
            itemsDensity = defaultItemsDensityLow;
            worldSpeed = World.worldSpeedSlow;
        } // end if
        currentWorldSpeed = World.worldSpeed;
    } // End of the function
    function addItem(x, y, z, itemNumber)
    {
        var _loc2 = WorldItem.createItem(worldItemsClip, x + tX, y, z, 100, this.getMovieNextHighestDepth(), itemNumber, worldItems.length);
        if (Constants.GetItemName(_loc2.iNumber) != "itemName_Coin" && Constants.GetItemType(_loc2.iType) != "itemType_Land")
        {
            var _loc3 = _loc2.symbol._xscale;
            _loc2.symbol._xscale = _loc3 / 2 + Math.random() * _loc3 / 2;
            if (Math.random() > 5.000000E-001)
            {
                _loc2.symbol._xscale = _loc2.symbol._xscale * -1;
            } // end if
        } // end if
        this.render(_loc2);
        worldItems.push(_loc2);
        if (itemNumber == Constants.__get__itemName_Cove4())
        {
            chestClip = _loc2;
        } // end if
    } // End of the function
    function removeItem(iorder)
    {
        var _loc2 = worldItems[iorder];
        this.removeMovie(_loc2);
        worldItems.splice(iorder, 1);
    } // End of the function
    function mapToScreen(item)
    {
        var _loc2 = new Object();
        var _loc4 = World.DISTFROMSCREEN / (World.DISTFROMSCREEN + item.rz);
        _loc2.x = originX + item.rx * _loc4;
        _loc2.y = originY - item.ry * _loc4;
        _loc2.scale = _loc4 * 100;
        if (Constants.GetItemName(item.iNumber) != "itemName_SandLayer2")
        {
            if (_loc2.x + item.symbol._width / 2 < -Constants.stageWidth / 2 || _loc2.x - item.symbol._width / 2 > Constants.stageWidth / 2)
            {
                _loc2.visible = false;
            }
            else
            {
                _loc2.visible = true;
            } // end if
        } // end else if
        return (_loc2);
    } // End of the function
    function render(item, i)
    {
        var _loc6 = this.mapToScreen(item);
        item._visible = _loc6.visible;
        if (_loc6.scale < 0)
        {
            item._visible = false;
        } // end if
        if (item._visible)
        {
            item._x = _loc6.x;
            item._y = _loc6.y;
            item._xscale = item._yscale = _loc6.scale;
            if (fogOn)
            {
                var _loc14 = new Color(item);
                var _loc4 = new Object();
                var _loc10 = (World.HIDEDIST - item.z + 100) / World.HIDEDIST * 100;
                var _loc9 = 20;
                _loc4.ra = _loc10;
                _loc4.rb = _loc9;
                _loc4.ga = _loc10;
                _loc4.gb = _loc9;
                _loc4.ba = _loc10;
                _loc4.bb = _loc9;
                _loc14.setTransform(_loc4);
            } // end if
            var _loc12 = Math.floor(item.z) - World.DISTFROMSCREEN + shipDistY + originY;
            var _loc13 = Math.floor(item.x);
            if (!item.underWater)
            {
                var _loc5 = Math.abs(item._x - ShipPosition) - item.symbol._width / 2 * (item._xscale / 100) - shipWidth / 2;
                var _loc7 = Math.abs(_loc12) - item.symbol._width / (WorldItem.lengthProp * 2) - shipLength / 4;
                if (cannonShot == true && Constants.GetItemName(item.iNumber) == "itemName_SandLayer1")
                {
                    var _loc8 = item.symbol._parent.cannon.ball._x * item._xscale / 100 * item.symbol._parent.cannon._xscale / 100;
                    if (_loc8 != NaN || _loc8 != undefined)
                    {
                        var _loc11 = _loc13 > 0 ? (1) : (-1);
                        _loc5 = Math.floor(Math.abs(_loc13 - ShipPosition - _loc11 * item.symbol._width / 2 - _loc11 * shipWidth / 2 + _loc8 + 20));
                        _loc7 = Math.floor(Math.abs(_loc12) - item.symbol._width / (WorldItem.lengthProp * 2) - shipLength / 2);
                    }
                    else
                    {
                        _loc7 = 100000;
                        _loc5 = 100000;
                    } // end else if
                    if (_loc5 > 0 && _loc5 < 30 && _loc7 < 10)
                    {
                        cannonShot = false;
                        item.symbol._parent.cannon.gotoAndStop("end");
                        --GameState.Lifes;
                        if (GameState.Lifes <= 0)
                        {
                            trace ("deadly collision with cannon ball");
                            SoundManager.createSound("sinking").start();
                            shipClip.gotoAndPlay("sink");
                        }
                        else
                        {
                            trace ("collision with cannon ball");
                            SoundManager.createSound("collision").start();
                            shipClip.gotoAndPlay("collision");
                        } // end else if
                        _root.panelLifesUpdate();
                    } // end if
                } // end if
                if (_loc5 < 0 && _loc7 < 0)
                {
                    switch (item.iType)
                    {
                        case Constants.__get__itemType_Collision():
                        {
                            --GameState.Lifes;
                            if (GameState.Lifes <= 0)
                            {
                                trace ("deadly collision");
                                SoundManager.createSound("sinking").start();
                                shipClip.gotoAndPlay("sink");
                            }
                            else
                            {
                                trace ("collision with " + Constants.GetItemName(item.iNumber) + ":" + item.underWater);
                                SoundManager.createSound("collision").start();
                                shipClip.gotoAndPlay("collision");
                                this.removeItem(i);
                            } // end else if
                            _root.panelLifesUpdate();
                            break;
                        } 
                        case Constants.__get__itemType_Collect():
                        {
                            GameState.Score = GameState.Score + 10;
                            _root.panelScoreUpdate();
                            this.removeItem(i);
                            trace ("+++ bonus collected");
                            shipClip.bonus.gotoAndPlay(1);
                            SoundManager.createSound("bonus").start();
                            break;
                        } 
                        case Constants.__get__itemType_Land():
                        {
                            if (Constants.GetItemName(item.iNumber) != "itemName_Cove4")
                            {
                                --GameState.Lifes;
                                if (GameState.Lifes <= 0)
                                {
                                    trace ("deadly collision");
                                    SoundManager.createSound("sinking").start();
                                    shipClip.gotoAndPlay("sink");
                                }
                                else
                                {
                                    trace ("collision with " + Constants.GetItemName(item.iNumber) + ":" + item.rz);
                                    SoundManager.createSound("collision").start();
                                    shipClip.gotoAndPlay("collision");
                                    this.removeItem(i);
                                } // end else if
                                _root.panelLifesUpdate();
                            } // end if
                            break;
                        } 
                    } // End of switch
                } // end if
                if (World.DEBUG)
                {
                    item.debugText = Math.floor(_loc5) + ":" + Math.floor(_loc7);
                } // end if
            } // end if
        } // end if
    } // End of the function
    function moveItems()
    {
        transZ = -currentWorldSpeed;
        GameState.Distance = GameState.Distance - transZ;
        World.minimapClip.update();
        tX = tX + transX;
        currentWorldSpeed = World.worldSpeed;
        sinY = Math.sin(rotY * World.TRANS);
        cosY = Math.cos(rotY * World.TRANS);
        for (var _loc2 = worldItems.length - 1; _loc2 >= 0; --_loc2)
        {
            var _loc3 = worldItems[_loc2];
            var _loc8 = worldItems[_loc2].x + transX;
            var _loc10 = worldItems[_loc2].y;
            var _loc7 = worldItems[_loc2].z + transZ;
            var _loc9 = _loc8 * cosY - _loc7 * sinY;
            var _loc6 = _loc10;
            var _loc4 = _loc7 * cosY + _loc8 * sinY;
            worldItems[_loc2].x = _loc9;
            worldItems[_loc2].y = _loc6;
            worldItems[_loc2].z = _loc4;
            _loc6 = _loc6 - World.DISTANCEFROMGROUND;
            _loc4 = _loc4 - World.DISTFROMSCREEN;
            worldItems[_loc2].rx = _loc9;
            worldItems[_loc2].ry = _loc6;
            worldItems[_loc2].rz = _loc4;
            var _loc11 = Math.floor(_loc3.z) - World.DISTFROMSCREEN + shipDistY + originY;
            var _loc13 = Math.floor(_loc3.x);
            var _loc12 = Math.abs(_loc11) - _loc3.symbol._width / (WorldItem.lengthProp * 2) - shipLength / 2;
            if (Math.random() < popupDensity && _loc12 > popupDistance && _loc3.underWater)
            {
                _loc3.popUp();
            } // end if
            var _loc5 = false;
            if (World.BLEEDINGOFFTHEBOTTOM)
            {
                if (_loc4 < -World.DISTANCEFROMGROUND - _loc3.symbol._height)
                {
                    _loc5 = true;
                } // end if
            }
            else if (_loc4 < -World.DISTANCEFROMGROUND + 10)
            {
                _loc5 = true;
            } // end else if
            if (_loc5)
            {
                this.removeItem(_loc2);
                continue;
            } // end if
            if (_loc4 > World.HIDEDIST)
            {
                _loc3._visible = false;
                continue;
            } // end if
            this.render(_loc3, _loc2);
        } // end of for
    } // End of the function
    function updateClouds(s)
    {
        var _instance = this;
        if (Math.random() * 100 < cloudsDensity || s)
        {
            var c = cloudsClip.attachMovie("cloud", "cloud" + this.getCloudsNextHighestDepth(), this.getCloudsNextHighestDepth());
            if (s)
            {
                c._x = Math.random() * 300 - 150;
            }
            else
            {
                c._x = Constants.stageWidth / 2 + c._width / 2;
            } // end else if
            c._xscale = Math.random() * 80 + 20;
            c._yscale = Math.random() * 40 + 90;
            c._y = -Constants.stageHeight / 2 + 20 + Math.random() * 30;
            c.onEnterFrame = function ()
            {
                c._x = c._x - _instance.cloudsSpeed;
                if (c._x + c._width / 2 < -Constants.stageWidth / 2)
                {
                    this.removeMovie(c);
                } // end if
            };
        } // end if
    } // End of the function
    function updateLightning()
    {
        if (Math.random() * 100 < lightningDensity)
        {
            lightningClip._x = -Math.random() * Constants.stageWidth - Constants.stageWidth / 2;
            lightningClip._y = -Constants.stageHeight / 2;
            SoundManager.createSound("thunder").start();
            lightningClip.play();
        } // end if
    } // End of the function
    function pickRandomItem(map)
    {
        var _loc2 = -1;
        var _loc3 = 0;
        var _loc4 = Constants.worldItemsName.length;
        var _loc1 = Math.floor(Math.random() * _loc4);
        while (_loc2 < 0)
        {
            if ((Constants.worldItemsMap[_loc1] == map || Constants.worldItemsMap[_loc1] == 0) && (Constants.worldItemsType[_loc1] == Constants.__get__itemType_Collision() || Constants.worldItemsType[_loc1] == Constants.__get__itemType_Collect()))
            {
                _loc2 = _loc1;
            } // end if
            _loc1 = Math.floor(Math.random() * _loc4);
            ++_loc3;
            if (_loc3 > 1000)
            {
                trace ("ERROR: Can\'t find an object for this map");
                break;
            } // end if
        } // end while
        return (_loc2);
    } // End of the function
    function onLoad()
    {
        this.init();
    } // End of the function
    function getMovieNextHighestDepth()
    {
        return (1000000 - _itemsdepth++);
    } // End of the function
    function getCloudsNextHighestDepth()
    {
        return (_cloudsdepth++);
    } // End of the function
    function removeMovie(mClip)
    {
        var _loc2 = this.getInstanceAtDepth(0);
        mClip.swapDepths(0);
        mClip.removeMovieClip();
        if (_loc2 != undefined)
        {
            _loc2.swapDepths(0);
        } // end if
    } // End of the function
    function resetMap()
    {
        this.setGameLevel();
    } // End of the function
    static function set G(inWorld)
    {
        m_Singleton = inWorld;
        //return (World.G());
        null;
    } // End of the function
    static function get G()
    {
        return (World.m_Singleton);
    } // End of the function
    static var m_Singleton = null;
    static var DEBUG = false;
    static var HORIZON = 300;
    static var VIEWANGLE = 1.396263E+000;
    static var DISTANCEFROMGROUND = 100;
    static var DISTFROMSCREEN = 200;
    static var HIDEDIST = 800;
    static var TRANS = 1.745329E-002;
    static var CORRIDORWIDTH = 245;
    static var SHIPEDGEBORDER = 40;
    static var BLEEDINGOFFTHEBOTTOM = true;
    var defaultItemsDensityHigh = 3.500000E-001;
    var defaultItemsDensityLow = 1.500000E-001;
    var itemsDensity = World.prototype.defaultItemsDensityHigh;
    var popupDensity = 1.000000E-002;
    var popupDistance = 60;
    var fogOn = true;
    var fogDist = 100;
    var transX = 0;
    var transZ = 0;
    var tX = 0;
    var rotY = 0;
    var originX = 0;
    var originY = -60;
    var currentTurnSpeed = 0;
    var turnSpeed = 4.000000E-001;
    var turnInertia = 9.100000E-001;
    var maxSpeed = 3.600000E+000;
    var _itemsdepth = 0;
    var _cloudsdepth = 0;
    static var worldSpeedFast = 6;
    static var worldSpeedSlow = 4;
    static var worldSpeed = World.worldSpeedFast;
    var currentWorldSpeed = World.worldSpeedFast;
    var m_Initialized = false;
    var shipDistY = 130;
    var shipLength = 5;
    var shipWidth = 30;
    var cloudsDensity = 2;
    var cloudsSpeed = 2;
    var lightningDensity = 2;
    var mouseEnabled = true;
    var stickyNav = true;
    var ShipPosition = 0;
    var cannonShot = false;
} // End of Class
