/* Flutter handles primary activation. Preserve separate-tab gestures on its links. */
function keepLinkGesture(event) {
  const modifier = (event.ctrlKey || event.metaKey) && event.button === 0;
  const middleButton = event.button === 1;
  if (!modifier && !middleButton) return;

  const anchor = event.composedPath().find(node =>
    node instanceof HTMLAnchorElement &&
    node.matches('a[flt-tappable][href], flt-platform-view > a[href]'));
  if (!anchor || anchor.origin !== window.location.origin) return;

  event.stopImmediatePropagation();
  if (modifier && event.type === 'click') {
    event.preventDefault();
    window.open(anchor.href, '_blank', 'noopener,noreferrer');
  }
}

for (const type of ['pointerdown', 'pointerup', 'click', 'auxclick']) {
  window.addEventListener(type, keepLinkGesture, true);
}
