/* Demo-deck bridge: lets the slides show an on-screen keyboard for the phone simulator.
   Inert unless the app is shown inside a frame. Safe to delete. */
(function(){
  if (window.parent === window) return;
  var EDIT = 'input:not([type=checkbox]):not([type=radio]):not([type=button]):not([type=submit]):not([type=file]):not([type=range]):not([type=color]):not([type=hidden]),textarea,[contenteditable=""],[contenteditable="true"]';
  function isEd(el){ return !!(el && el.matches && el.matches(EDIT)); }
  function post(m){ try{ parent.postMessage(Object.assign({sim:1}, m), '*'); }catch(e){} }
  document.addEventListener('focusin', function(e){ if (isEd(e.target)) post({t:'kb', show:true}); });
  document.addEventListener('focusout', function(e){ if (isEd(e.target)) post({t:'kb', show:false}); });
  document.addEventListener('keydown', function(e){ if (isEd(document.activeElement)) post({t:'key', key:e.key}); }, true);
  window.addEventListener('message', function(e){
    var m = e.data; if (!m || !m.simcmd) return;
    var el = document.activeElement;
    if (m.simcmd === 'fit'){ if (isEd(el)) setTimeout(function(){ try{ el.scrollIntoView({block:'center'}); }catch(x){} }, 60); return; }
    if (!isEd(el)) return;
    if (m.simcmd === 'type'){ document.execCommand('insertText', false, m.text); }
    else if (m.simcmd === 'back'){ document.execCommand('delete'); }
    else if (m.simcmd === 'enter'){
      if (el.tagName === 'TEXTAREA' || el.isContentEditable){ document.execCommand('insertText', false, '\n'); }
      else {
        ['keydown','keyup'].forEach(function(t){ el.dispatchEvent(new KeyboardEvent(t, {key:'Enter', code:'Enter', bubbles:true})); });
        if (el.form && el.form.requestSubmit){ try{ el.form.requestSubmit(); }catch(x){} }
      }
    }
  });
})();
