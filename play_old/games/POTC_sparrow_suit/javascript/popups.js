function popup( url, w, h, windowName, r, st, s, l, m, t) { 
  try {
    win.close();
  } catch(e) {    
  }
  //w = 5;
  h += 15;
  var winl = (screen.width-w)/2;
  var wint = (screen.height-h)/2;
  win = window.open(url, windowName, 'width=' +w+ ', height=' +h+ ',  resizable=' +r+ ', status= ' +st+ ', scrollbars=' +s+ ', location=' +l+ ', menubar=' +m+  ', toolbar= ' +t+ ', left='+winl+', top='+wint);
  win.focus();    
}
