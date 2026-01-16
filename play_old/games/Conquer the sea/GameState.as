class GameState
{
    static var __set__CurrentState, m_CurrentGameState, __get__CurrentState;
    function GameState()
    {
    } // End of the function
    static function Initialize()
    {
        GameState.__set__CurrentState(Constants.GameState_Idle);
        CurrentMap = 1;
        Score = 0;
        Time = 0;
        Distance = 0;
        Lifes = 3;
    } // End of the function
    static function set CurrentState(inGameState)
    {
        trace ("GameState: Setting State To: " + Constants.GetGameStateString(inGameState));
        Debug.Assert(inGameState >= 0 && inGameState < Constants.__get__GameState_Count(), "Trying to set an invalid Game State");
        m_CurrentGameState = inGameState;
        //return (GameState.CurrentState());
        null;
    } // End of the function
    static function get CurrentState()
    {
        return (GameState.m_CurrentGameState);
    } // End of the function
    static function HandleEvent(inGameEvent)
    {
        trace ("GameState: Recieved event: " + inGameEvent);
        Debug.Assert(inGameEvent >= 0 && inGameEvent < Constants.__get__GameEvent_Count(), "Trying to use an invalid Game Event");
        switch (GameState.__get__CurrentState())
        {
            case Constants.__get__GameState_Playing():
            {
                switch (inGameEvent)
                {
                    case Constants.__get__GameEvent_Collision():
                    {
                        GameState.__set__CurrentState(Constants.GameState_Idle);
                        break;
                    } 
                    case Constants.__get__GameEvent_Win():
                    {
                        GameState.__set__CurrentState(Constants.GameState_Win);
                        GameState.Win();
                        break;
                    } 
                    case Constants.__get__GameEvent_Lose():
                    {
                        GameState.__set__CurrentState(Constants.GameState_Lose);
                        GameState.Lose();
                        break;
                    } 
                    case Constants.__get__GameEvent_Help():
                    {
                        PopupWindow.hideWindow();
                        GameState.Help();
                        GameState.__set__CurrentState(Constants.GameState_Idle);
                        break;
                    } 
                    case Constants.__get__GameEvent_Instructions():
                    {
                        PopupWindow.hideWindow();
                        GameState.NewGameWithInstructions();
                        GameState.__set__CurrentState(Constants.GameState_Playing);
                        break;
                    } 
                    default:
                    {
                        Debug.Assert(false, "Playing: Unhandled Game Event " + inGameEvent);
                        break;
                    } 
                } // End of switch
                break;
            } 
            case Constants.__get__GameState_Lose():
            {
                switch (inGameEvent)
                {
                    case Constants.__get__GameEvent_NewGame():
                    {
                        PopupWindow.hideWindow();
                        GameState.NewGame();
                        GameState.__set__CurrentState(Constants.GameState_Playing);
                        break;
                    } 
                    case Constants.__get__GameEvent_Level():
                    {
                        PopupWindow.hideWindow();
                        GameState.Levels();
                        break;
                    } 
                    default:
                    {
                        Debug.Assert(false, "Playing: Unhandled Game Event " + inGameEvent);
                        break;
                    } 
                } // End of switch
                break;
            } 
            case Constants.__get__GameState_Win():
            {
                switch (inGameEvent)
                {
                    case Constants.__get__GameEvent_NewGame():
                    {
                        PopupWindow.hideWindow();
                        GameState.NewGame();
                        GameState.__set__CurrentState(Constants.GameState_Playing);
                        break;
                    } 
                    case Constants.__get__GameEvent_Level():
                    {
                        PopupWindow.hideWindow();
                        GameState.Levels();
                        break;
                    } 
                    default:
                    {
                        Debug.Assert(false, "Playing: Unhandled Game Event " + inGameEvent);
                        break;
                    } 
                } // End of switch
                break;
            } 
            case Constants.__get__GameState_Idle():
            {
                switch (inGameEvent)
                {
                    case Constants.__get__GameEvent_NewGame():
                    {
                        PopupWindow.hideWindow();
                        GameState.NewGame();
                        GameState.__set__CurrentState(Constants.GameState_Playing);
                        break;
                    } 
                    case Constants.__get__GameEvent_Map():
                    {
                        PopupWindow.hideWindow();
                        PopupWindow.showWindow(Constants.__get__UIWindow_Map());
                        break;
                    } 
                    case Constants.__get__GameEvent_Instructions():
                    {
                        PopupWindow.hideWindow();
                        PopupWindow.showWindow(Constants.__get__UIWindow_Instructions());
                        break;
                    } 
                    case Constants.__get__GameEvent_Level():
                    {
                        PopupWindow.hideWindow();
                        GameState.Levels();
                        break;
                    } 
                    case Constants.__get__GameEvent_ReturnToGame():
                    {
                        PopupWindow.hideWindow();
                        GameState.ReturnToGame();
                        GameState.__set__CurrentState(Constants.GameState_Playing);
                        break;
                    } 
                    default:
                    {
                        Debug.Assert(false, "Playing: Unhandled Game Event " + inGameEvent);
                        break;
                    } 
                } // End of switch
                break;
            } 
            default:
            {
                Debug.Assert(false, "Bad Game State");
                break;
            } 
        } // End of switch
    } // End of the function
    static function NewGame()
    {
        _root.setImageMouse(true);
        _root.gotoAndPlay("restart");
    } // End of the function
    static function NewGameWithInstructions()
    {
        _root.setImageMouse(true);
        _root.gotoAndPlay("help");
    } // End of the function
    static function ReturnToGame()
    {
        _root.setImageMouse(true);
        _root.gotoAndStop("game");
    } // End of the function
    static function Win()
    {
        _root.setImageMouse(false);
        PopupWindow.showWindow(Constants.__get__UIWindow_Win());
    } // End of the function
    static function Lose()
    {
        _root.setImageMouse(false);
        PopupWindow.showWindow(Constants.__get__UIWindow_Lose());
    } // End of the function
    static function Help()
    {
        _root.setImageMouse(false);
        PopupWindow.showWindow(Constants.__get__UIWindow_Help());
    } // End of the function
    static function Levels()
    {
        _root.gotoAndStop("level");
        _root.setImageMouse(false);
        PopupWindow.showWindow(Constants.__get__UIWindow_Level());
    } // End of the function
    static var Score = 0;
    static var Time = 0;
    static var Distance = 0;
    static var Lifes = 3;
    static var CurrentMap = 1;
    static var Maps = 4;
    static var Level = 1;
} // End of Class
