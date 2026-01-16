exitLinkArray = new Array();
exitLinkArray[0] = escape("Exit_Narnia_sell+movies_live+action_order");
exitLinkArray[1] = escape("Exit_Narnial+movies_live+main_site");


function pop(sCase) {
	switch(sCase) {
		case "order":
			win = window.open('http://go-disneyshopping.com/SHTheChroniclesOfNarniaTheLionTheWitchAndTheWardrobeFSDVDwbonusmovieposter', 'order');
			win.focus();
			hitbox.Set_hbLink(exitLinkArray[0]);
		break;
		case "sweepstakes":
			win = window.open('sweepstakes/prizes.html', 'sweepstakes');
			win.focus();
		break;
		case "game":
			launchPopUpWindow('adventureGame/index.html', 'game', 644, 599);
			//hitbox.Set_hbLink(exitLinkArray[0]);
		break;
		case "wallpaper":
			launchPopUpWindow('wallpaper'+pop.arguments[1]+'-'+pop.arguments[2]+'.html','wallpaper', pop.arguments[2]+30, (pop.arguments[2]*4/3)+50, 1, 1);
		break;
		case "site":
			hitbox.Set_hbLink(exitLinkArray[1]);
			window.location='../index_flash.html';
			break;
		case "ecards":
			hitbox.Set_hbPageView(pageArray[22],contentArray[22]);
			launchPopUpWindow('http://disney.go.com/disneyvideos/javascript/disclaimer/disclaimer.html?http://www.narniaecards.com/ecards/','intermediate', 370, 210);
			break;
		case "activities":
			win = window.open("http://adisney.go.com/disneyvideos/liveaction/narnia/assets/pdf/holidaykit.pdf", 'activities');
			win.focus();
			hitbox.Set_hbPageView(pageArray[23],contentArray[23]);
			break;
		//case "trailer":
			//launchPopUpWindow('http://www.totaleclips.com/player/splash.aspx?clipid=e24736&custid=3&playerid=2', 'trailer', 340, 480);
			//hitbox.Set_hbLink(exitLinkArray[1]);
		//break;
	}
}

function openRatingsDisclaimer(URL){
	win = window.open('http://disney.go.com/disneypictures/javascript/disclaimer/index.html?http://'+URL, 'intermediate', 'toolbar=0,scrollbars=0,location=0,statusbar=0,menubar=0,resizable=0,width=370,height=210');
}
