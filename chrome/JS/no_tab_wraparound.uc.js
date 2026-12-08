// ==UserScript==
// @name           No Tab Wraparound
// @description    Blocks Ctrl+Tab/Ctrl+Shift+Tab from wrapping around tabs
// @destination    %APPDATA%\Mozilla\Firefox\Profiles\<profile>\chrome\JS\
// ==/UserScript==
window.addEventListener("keydown", function(e) {
  if (!e.ctrlKey || e.key !== "Tab") return;
  const tabs    = gBrowser.tabs;
  const current = gBrowser.tabContainer.selectedIndex; // current tab index
  const last    = tabs.length - 1;                     // index of last tab
  const blocking = (!e.shiftKey && current === last) || // at last tab going forward
                   ( e.shiftKey && current === 0);      // at first tab going backward
  if (blocking) {
    e.preventDefault();
    e.stopImmediatePropagation();
  }
}, true);