/* Progressive enhancement: native navigation/search still work without JavaScript. */
(() => {
 'use strict';
 const dialog = document.getElementById('ow-menu-dialog');
 const trigger = document.querySelector('.ow-menu-toggle');
 if (dialog && trigger && typeof dialog.showModal === 'function') {
  document.documentElement.classList.add('ow-js');
  trigger.addEventListener('click', () => {
   document.querySelector('.ow-search')?.removeAttribute('open');
   dialog.showModal();
   trigger.setAttribute('aria-expanded', 'true');
   document.body.classList.add('ow-drawer-open');
   dialog.querySelector('.ow-menu-close').focus();
  });
  const close = () => dialog.close();
  dialog.querySelector('.ow-menu-close').addEventListener('click', close);
  dialog.addEventListener('close', () => {
   trigger.setAttribute('aria-expanded', 'false');
   document.body.classList.remove('ow-drawer-open');
   if (trigger.getBoundingClientRect().width) trigger.focus({preventScroll:true});
  });
  dialog.addEventListener('click', event => {
   if (event.target !== dialog) return;
   const r = dialog.getBoundingClientRect();
   if (event.clientX < r.left || event.clientX > r.right || event.clientY < r.top || event.clientY > r.bottom) close();
  });
  // Native showModal supplies inert background and focus containment; explicit wrap covers edge cases.
  dialog.addEventListener('keydown', event => {
   if (event.key !== 'Tab') return;
   const targets = [...dialog.querySelectorAll('a[href],button,input:not([type=hidden]),select,textarea,[tabindex="0"]')].filter(el => !el.disabled && el.getClientRects().length);
   const first = targets[0], last = targets[targets.length - 1];
   if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
   else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
  });
  window.matchMedia('(min-width:1024px)').addEventListener('change', event => { if (event.matches && dialog.open) close(); });
 }
 const search = document.querySelector('.ow-search');
 search?.addEventListener('toggle', () => { if (search.open) search.querySelector('input[type=search]').focus(); });
 search?.addEventListener('keydown', event => {
  if (event.key === 'Escape' && search.open) { search.open = false; search.querySelector('summary').focus(); }
 });
 document.addEventListener('click', event => { if (search?.open && !search.contains(event.target)) search.open = false; });
 document.querySelectorAll('a[href="#main-content"]').forEach(link => link.addEventListener('click', () => document.getElementById('main-content')?.focus({preventScroll:true})));
 // Preserve WooCommerce as the authority. Classic updates use native fragments;
 // Blocks events ask that same mechanism to refresh, without computing cart totals.
 ['wc-blocks_added_to_cart','wc-blocks_removed_from_cart'].forEach(name => document.addEventListener(name, () => {
  if (window.jQuery) window.jQuery(document.body).trigger('wc_fragment_refresh');
 }));
 // Existing Blocks cart store also reports quantity changes. Subscribe only when
 // WooCommerce has loaded it; do not add its framework to ordinary pages.
 window.addEventListener('load', () => {
  const data = window.wp?.data;
  if (!data || !window.jQuery || !data.select('wc/store/cart')) return;
  let previous;
  data.subscribe(() => {
   const store = data.select('wc/store/cart');
   if (!store?.hasFinishedResolution('getCartData', [])) return;
   const count = store.getCartData().itemsCount;
   if (typeof count !== 'number' || count === previous) return;
   const changed = previous !== undefined;
   previous = count;
   if (changed) window.jQuery(document.body).trigger('wc_fragment_refresh');
  });
 });
})();
