/* Read native Blocks state only. WooCommerce owns totals, mutations and checkout. */
(function (wp) {
  'use strict';
  var lastCount;
  function syncBag() {
    var store = wp.data.select('wc/store/cart');
    if (!store || !store.getCartData) return;
    var cart = store.getCartData();
    if (!cart || typeof cart.itemsCount !== 'number') return;
    if (store.hasFinishedResolution && !store.hasFinishedResolution('getCartData')) return;
    var count = cart.itemsCount;
    if (count === lastCount) return;
    lastCount = count;
    document.querySelectorAll('.ow-cart-link').forEach(function (link) {
      var badge = link.querySelector('.ow-cart-count');
      if (badge) badge.textContent = String(count);
      link.setAttribute('aria-label', wp.i18n.sprintf(wp.i18n._n('Shopping bag, %d item', 'Shopping bag, %d items', count, 'kapee-child'), count));
    });
  }
  wp.data.subscribe(syncBag, 'wc/store/cart');
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', syncBag);
  else syncBag();
})(window.wp);
