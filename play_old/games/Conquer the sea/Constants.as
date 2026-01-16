class Constants
{
    static var __get__itemType_Debug, __get__itemType_Collision, __get__itemType_Collect, __get__itemType_Land, __get__itemName_Dot, __get__itemName_Coin, __get__itemName_DriftWood, __get__itemName_Octopus, __get__itemName_SeaDragon, __get__itemName_PurpleMountainLayer1, __get__itemName_PurpleMountainLayer2, __get__itemName_PurpleMountainLayer3, __get__itemName_Anchor, __get__itemName_Wheel, __get__itemName_ShipWreckIsle, __get__itemName_ShipWreckIsleSign, __get__itemName_ShipWreck, __get__itemName_Raft, __get__itemName_Bucket, __get__itemName_CannonBall, __get__itemName_SandLandLayer1, __get__itemName_SandLandLayer2, __get__itemName_SandLandLayerSign, __get__itemName_BrokeParts1, __get__itemName_BrokeParts2, __get__itemName_Log, __get__itemName_Gorde1, __get__itemName_Gorde2, __get__itemName_Cove1, __get__itemName_CoveSign, __get__itemName_Cove2, __get__itemName_Cove3, __get__itemName_Cove4, __get__itemName_Net1, __get__itemName_Net2, __get__UIWindow_Instructions, __get__UIWindow_Help, __get__UIWindow_Map, __get__UIWindow_Win, __get__UIWindow_Lose, __get__UIWindow_GetCode, __get__UIWindow_Level, __get__GameEvent_NewGame, __get__GameEvent_Win, __get__GameEvent_Lose, __get__GameEvent_Collision, __get__GameEvent_Help, __get__GameEvent_Map, __get__GameEvent_Instructions, __get__GameEvent_ReturnToGame, __get__GameEvent_Level, __get__GameState_Idle, __get__GameState_Loading, __get__GameState_Playing, __get__GameState_Win, __get__GameState_Lose, __get__GameEvent_Count, __get__GameState_Count, __get__UIWindow_Count, __get__itemName_Count, __get__itemName_GordeSign, __get__itemType_Count;
    function Constants()
    {
    } // End of the function
    static function get itemType_Debug()
    {
        return (0);
    } // End of the function
    static function get itemType_Collision()
    {
        return (1);
    } // End of the function
    static function get itemType_Collect()
    {
        return (2);
    } // End of the function
    static function get itemType_Land()
    {
        return (3);
    } // End of the function
    static function get itemType_Count()
    {
        return (4);
    } // End of the function
    static function GetItemType(inType)
    {
        switch (inType)
        {
            case Constants.__get__itemType_Debug():
            {
                return ("itemType_Debug");
            } 
            case Constants.__get__itemType_Collision():
            {
                return ("itemType_Collision");
            } 
            case Constants.__get__itemType_Collect():
            {
                return ("itemType_Collect");
            } 
            case Constants.__get__itemType_Land():
            {
                return ("itemType_Land");
            } 
        } // End of switch
        return ("Unknown");
    } // End of the function
    static function get itemName_Dot()
    {
        return (0);
    } // End of the function
    static function get itemName_Coin()
    {
        return (1);
    } // End of the function
    static function get itemName_DriftWood()
    {
        return (2);
    } // End of the function
    static function get itemName_Octopus()
    {
        return (3);
    } // End of the function
    static function get itemName_SeaDragon()
    {
        return (4);
    } // End of the function
    static function get itemName_PurpleMountainLayer1()
    {
        return (5);
    } // End of the function
    static function get itemName_PurpleMountainLayer2()
    {
        return (6);
    } // End of the function
    static function get itemName_PurpleMountainLayer3()
    {
        return (7);
    } // End of the function
    static function get itemName_Anchor()
    {
        return (8);
    } // End of the function
    static function get itemName_Wheel()
    {
        return (9);
    } // End of the function
    static function get itemName_ShipWreckIsle()
    {
        return (10);
    } // End of the function
    static function get itemName_ShipWreckIsleSign()
    {
        return (11);
    } // End of the function
    static function get itemName_ShipWreck()
    {
        return (12);
    } // End of the function
    static function get itemName_BrokeParts1()
    {
        return (13);
    } // End of the function
    static function get itemName_BrokeParts2()
    {
        return (14);
    } // End of the function
    static function get itemName_Raft()
    {
        return (15);
    } // End of the function
    static function get itemName_Bucket()
    {
        return (16);
    } // End of the function
    static function get itemName_CannonBall()
    {
        return (17);
    } // End of the function
    static function get itemName_SandLandLayer1()
    {
        return (18);
    } // End of the function
    static function get itemName_SandLandLayer2()
    {
        return (19);
    } // End of the function
    static function get itemName_SandLandLayerSign()
    {
        return (20);
    } // End of the function
    static function get itemName_Log()
    {
        return (21);
    } // End of the function
    static function get itemName_Gorde1()
    {
        return (22);
    } // End of the function
    static function get itemName_Gorde2()
    {
        return (23);
    } // End of the function
    static function get itemName_GordeSign()
    {
        return (24);
    } // End of the function
    static function get itemName_Cove1()
    {
        return (25);
    } // End of the function
    static function get itemName_CoveSign()
    {
        return (26);
    } // End of the function
    static function get itemName_Cove2()
    {
        return (27);
    } // End of the function
    static function get itemName_Cove3()
    {
        return (28);
    } // End of the function
    static function get itemName_Cove4()
    {
        return (29);
    } // End of the function
    static function get itemName_Net1()
    {
        return (30);
    } // End of the function
    static function get itemName_Net2()
    {
        return (31);
    } // End of the function
    static function get itemName_Count()
    {
        return (32);
    } // End of the function
    static function GetItemName(inName)
    {
        switch (inName)
        {
            case Constants.__get__itemName_Dot():
            {
                return ("itemName_Dot");
            } 
            case Constants.__get__itemName_Coin():
            {
                return ("itemName_Coin");
            } 
            case Constants.__get__itemName_DriftWood():
            {
                return ("itemName_DriftWood");
            } 
            case Constants.__get__itemName_Octopus():
            {
                return ("itemName_Octopus");
            } 
            case Constants.__get__itemName_SeaDragon():
            {
                return ("itemName_SeaDragon");
            } 
            case Constants.__get__itemName_PurpleMountainLayer1():
            {
                return ("itemName_PurpleMountainLayer1");
            } 
            case Constants.__get__itemName_PurpleMountainLayer2():
            {
                return ("itemName_PurpleMountainLayer2");
            } 
            case Constants.__get__itemName_PurpleMountainLayer3():
            {
                return ("itemName_PurpleMountainLayer3");
            } 
            case Constants.__get__itemName_Anchor():
            {
                return ("itemName_Anchor");
            } 
            case Constants.__get__itemName_Wheel():
            {
                return ("itemName_Wheel");
            } 
            case Constants.__get__itemName_ShipWreckIsle():
            {
                return ("itemName_ShipWreckIsle");
            } 
            case Constants.__get__itemName_ShipWreckIsleSign():
            {
                return ("itemName_ShipWreckIsleSign");
            } 
            case Constants.__get__itemName_ShipWreck():
            {
                return ("itemName_ShipWreck");
            } 
            case Constants.__get__itemName_ShipWreckIsleSign():
            {
                return ("itemName_ShipWreckIsleSign");
            } 
            case Constants.__get__itemName_Raft():
            {
                return ("itemName_Raft");
            } 
            case Constants.__get__itemName_Bucket():
            {
                return ("itemName_Bucket");
            } 
            case Constants.__get__itemName_CannonBall():
            {
                return ("itemName_CannonBall");
            } 
            case Constants.__get__itemName_SandLandLayer1():
            {
                return ("itemName_SandLayer1");
            } 
            case Constants.__get__itemName_SandLandLayer2():
            {
                return ("itemName_SandLayer2");
            } 
            case Constants.__get__itemName_SandLandLayerSign():
            {
                return ("itemName_SandLayerSign");
            } 
            case Constants.__get__itemName_BrokeParts1():
            {
                return ("itemName_BrokeParts1");
            } 
            case Constants.__get__itemName_BrokeParts2():
            {
                return ("itemName_BrokeParts2");
            } 
            case Constants.__get__itemName_Log():
            {
                return ("itemName_Log");
            } 
            case Constants.__get__itemName_Gorde1():
            {
                return ("itemName_Gorde1");
            } 
            case Constants.__get__itemName_Gorde2():
            {
                return ("itemName_Gorde2");
            } 
            case Constants.__get__itemName_Gorde2():
            {
                return ("itemName_GordeSign");
            } 
            case Constants.__get__itemName_Cove1():
            {
                return ("itemName_Cove1");
            } 
            case Constants.__get__itemName_CoveSign():
            {
                return ("itemName_CoveSign");
            } 
            case Constants.__get__itemName_Cove2():
            {
                return ("itemName_Cove2");
            } 
            case Constants.__get__itemName_Cove3():
            {
                return ("itemName_Cove3");
            } 
            case Constants.__get__itemName_Cove4():
            {
                return ("itemName_Cove4");
            } 
            case Constants.__get__itemName_Net1():
            {
                return ("itemName_Net1");
            } 
            case Constants.__get__itemName_Net2():
            {
                return ("itemName_Net2");
            } 
        } // End of switch
        return ("Unknown");
    } // End of the function
    static function get UIWindow_Instructions()
    {
        return (0);
    } // End of the function
    static function get UIWindow_Help()
    {
        return (1);
    } // End of the function
    static function get UIWindow_Map()
    {
        return (2);
    } // End of the function
    static function get UIWindow_Win()
    {
        return (3);
    } // End of the function
    static function get UIWindow_Lose()
    {
        return (4);
    } // End of the function
    static function get UIWindow_GetCode()
    {
        return (5);
    } // End of the function
    static function get UIWindow_Level()
    {
        return (6);
    } // End of the function
    static function get UIWindow_Count()
    {
        return (7);
    } // End of the function
    static function GetUIWindowString(inName)
    {
        switch (inName)
        {
            case Constants.__get__UIWindow_Instructions():
            {
                return ("UIWindow_Instructions");
            } 
            case Constants.__get__UIWindow_Help():
            {
                return ("UIWindow_Help");
            } 
            case Constants.__get__UIWindow_Map():
            {
                return ("UIWindow_Map");
            } 
            case Constants.__get__UIWindow_Win():
            {
                return ("UIWindow_Win");
            } 
            case Constants.__get__UIWindow_Lose():
            {
                return ("UIWindow_Lose");
            } 
            case Constants.__get__UIWindow_GetCode():
            {
                return ("UIWindow_GetCode");
            } 
            case Constants.__get__UIWindow_Level():
            {
                return ("UIWindow_Level");
            } 
        } // End of switch
        return ("Unknown");
    } // End of the function
    static function get GameEvent_NewGame()
    {
        return (0);
    } // End of the function
    static function get GameEvent_Win()
    {
        return (1);
    } // End of the function
    static function get GameEvent_Lose()
    {
        return (2);
    } // End of the function
    static function get GameEvent_Collision()
    {
        return (3);
    } // End of the function
    static function get GameEvent_Help()
    {
        return (4);
    } // End of the function
    static function get GameEvent_Map()
    {
        return (5);
    } // End of the function
    static function get GameEvent_Instructions()
    {
        return (6);
    } // End of the function
    static function get GameEvent_ReturnToGame()
    {
        return (7);
    } // End of the function
    static function get GameEvent_Level()
    {
        return (8);
    } // End of the function
    static function get GameEvent_Count()
    {
        return (9);
    } // End of the function
    static function GetGameEventString(inState)
    {
        switch (inState)
        {
            case Constants.__get__GameEvent_NewGame():
            {
                return ("GameEvent_NewGame");
            } 
            case Constants.__get__GameEvent_Win():
            {
                return ("GameEvent_Win");
            } 
            case Constants.__get__GameEvent_Lose():
            {
                return ("GameEvent_Lose");
            } 
            case Constants.__get__GameEvent_Collision():
            {
                return ("GameEvent_Collision");
            } 
            case Constants.__get__GameEvent_Help():
            {
                return ("GameEvent_Help");
            } 
            case Constants.__get__GameEvent_Map():
            {
                return ("GameEvent_Map");
            } 
            case Constants.__get__GameEvent_Instructions():
            {
                return ("GameEvent_Instructions");
            } 
            case Constants.__get__GameEvent_ReturnToGame():
            {
                return ("ReturnToGame");
            } 
            case Constants.__get__GameEvent_Level():
            {
                return ("GameEvent_Level");
            } 
        } // End of switch
        return ("Unknown");
    } // End of the function
    static function get GameState_Idle()
    {
        return (0);
    } // End of the function
    static function get GameState_Loading()
    {
        return (1);
    } // End of the function
    static function get GameState_Playing()
    {
        return (2);
    } // End of the function
    static function get GameState_Win()
    {
        return (3);
    } // End of the function
    static function get GameState_Lose()
    {
        return (4);
    } // End of the function
    static function get GameState_Count()
    {
        return (5);
    } // End of the function
    static function GetGameStateString(inState)
    {
        switch (inState)
        {
            case Constants.__get__GameState_Idle():
            {
                return ("GameState_Idle");
            } 
            case Constants.__get__GameState_Loading():
            {
                return ("GameState_Loading");
            } 
            case Constants.__get__GameState_Playing():
            {
                return ("GameState_Playing");
            } 
            case Constants.__get__GameState_Win():
            {
                return ("GameState_Win");
            } 
            case Constants.__get__GameState_Lose():
            {
                return ("GameState_Lose");
            } 
        } // End of switch
        return ("Unknown");
    } // End of the function
    static var distanceFromScreen = 200;
    static var stageWidth = 495;
    static var stageHeight = 298;
    static var mapDistance = [0 * World.worldSpeed, 170 * World.worldSpeed, 350 * World.worldSpeed, 500 * World.worldSpeed, 700 * World.worldSpeed];
    static var totalMapDistance = Constants.mapDistance[4] + Constants.mapDistance[1] + World.HORIZON + World.DISTFROMSCREEN - 800;
    static var worldItemsName = ["dot", "coin", "driftwood", "octopus", "sea dragon", "purple_mountain_layer1", "purple_mountain_layer2", "purple_mountain_layer3", "anchor", "wheel", "shipwreckisle", "shipwrecksign", "shipwreck", "brokeparts1", "brokeparts2", "raft", "bucket", "cannonball", "sandland_layer1", "sandland_layer2", "blackbeachSign", "log", "gorde1", "gorde2", "gorgeSign", "cove1", "coveSign", "cove2", "cove3", "cove4", "net1", "net2"];
    static var worldItemsType = [Constants.__get__itemType_Debug(), Constants.__get__itemType_Collect(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Collision(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land(), Constants.__get__itemType_Land()];
    static var worldItemsMap = [1, 0, 0, 1, 1, -1, -1, -1, 2, 2, -1, -1, -1, 2, 2, -1, 3, -1, -1, -1, -1, 0, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1];
} // End of Class
