class SoundManager
{
    static var depth, masterClip, masterSound, sounds, lastVolume, unique;
    function SoundManager()
    {
    } // End of the function
    static function initialize()
    {
        depth = 0;
        masterClip = _level0.createEmptyMovieClip("masterClip", 50077);
        masterSound = new Sound(SoundManager.masterClip);
        SoundManager.masterSound.setVolume(100);
        sounds = new Array();
        lastVolume = SoundManager.masterSound.getVolume();
        unique = false;
    } // End of the function
    function setUnique(val)
    {
        unique = val;
    } // End of the function
    function getUnique()
    {
        return (SoundManager.unique);
    } // End of the function
    static function getSounds()
    {
        return (SoundManager.sounds);
    } // End of the function
    static function mute()
    {
        lastVolume = SoundManager.masterSound.getVolume();
        SoundManager.masterSound.setVolume(0);
    } // End of the function
    static function unmute()
    {
        SoundManager.masterSound.setVolume(SoundManager.lastVolume);
    } // End of the function
    static function setVolume(vol)
    {
        SoundManager.masterSound.setVolume(vol);
    } // End of the function
    static function getVolume()
    {
        return (SoundManager.masterSound.getVolume());
    } // End of the function
    static function setPan(num)
    {
        SoundManager.masterSound.setPan(num);
    } // End of the function
    static function getPan()
    {
        return (SoundManager.masterSound.getPan());
    } // End of the function
    static function createSound(name)
    {
        if (SoundManager.unique)
        {
            for (var _loc2 = 0; _loc2 < SoundManager.getSounds().length; ++_loc2)
            {
                if (SoundManager.getSounds()[_loc2].name == name)
                {
                    return (SoundManager.getSounds()[_loc2].mySound);
                } // end if
            } // end of for
        } // end if
        depth = ++SoundManager.depth;
        var _loc3 = SoundManager.masterClip.createEmptyMovieClip("SoundClip_" + SoundManager.depth, SoundManager.depth);
        _loc3.depth = SoundManager.depth;
        var _loc4 = SoundManager.masterClip["Sound_" + SoundManager.depth] = new Sound(_loc3);
        _loc4.attachSound(name);
        if (!SoundManager.unique)
        {
            _loc4.onSoundComplete = function ()
            {
                SoundManager.removeSound(this);
            };
        } // end if
        SoundManager.sounds.push({name: name, mySound: _loc4, clip: _loc3});
        return (_loc4);
    } // End of the function
    static function removeSound(tmp)
    {
        for (var _loc1 = 0; _loc1 < SoundManager.getSounds().length; ++_loc1)
        {
            if (SoundManager.getSounds()[_loc1].mySound == tmp)
            {
                delete SoundManager.masterClip["Sound_" + SoundManager.getSounds()[_loc1].clip.depth];
                SoundManager.getSounds()[_loc1].clip.removeMovieClip();
                SoundManager.getSounds().splice(_loc1, 1);
                break;
            } // end if
        } // end of for
    } // End of the function
    static function getSound(name)
    {
        return (SoundManager.createSound(name));
    } // End of the function
    static function start(name, secondsOffset, loops)
    {
        for (var _loc1 = 0; _loc1 < SoundManager.getSounds().length; ++_loc1)
        {
            if (SoundManager.getSounds()[_loc1].name == name)
            {
                SoundManager.getSounds()[_loc1].mySound.start(secondsOffset, loops);
                break;
            } // end if
        } // end of for
    } // End of the function
} // End of Class
