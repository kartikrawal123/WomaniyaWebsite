# O Womaniya child-theme foundation

Milestone 3A intentionally preserves the existing Kapee demo rendering. The body
receives `ow-foundation` and inherited `--ow-*` variables. Typography/components
are **opt-in**; no global body font, heading, button, `.woocommerce`, `.vc_row`,
`.container`, header or footer override is applied.

## Module ownership

- `tokens.css`: colours, font families, fluid scale, spacing, widths, ratios and responsive tokens.
- `typography.css`: local font declarations, `.ow-scope` body type, explicit semantic-size classes.
- `layout.css`: `.ow-container`, `.ow-section`, `.ow-stack`, `.ow-grid`, `.ow-surface`.
- `controls.css`: `.ow-button`, secondary modifier, `.ow-icon-button`, `.ow-field`, `.ow-input`, errors.
- `commerce.css`: opt-in grid/media/title/price/status primitives for future native WooCommerce hooks.
- `accessibility.css`: visible focus, inverse-surface tokens, reduced motion, forced colours.

Use `.ow-scope` on approved future WPBakery sections to inherit body typography.
Use heading classes on correct semantic headings, not as a substitute for heading
hierarchy. `.ow-container` must not be nested inside a competing fixed-width
container without checking its gutters. Layout breakpoints are 480/768/1024px;
content caps at 1280px. These do not alter Kapee's own breakpoints.

The approved revised prototype supersedes the earlier draft's 3:4 product ratio:
`--ow-product-ratio: 2 / 3` and larger editorial title tokens reflect the revision.
No prototype markup, mock catalogue, image, search/filter application or JavaScript
was copied into WordPress. Only the approved font assets were reused.

Keep WooCommerce prices, stock, sale state, forms, sessions and transactions native.
Classes provide appearance only. `.ow-price` must wrap native formatted price HTML;
never hardcode rupees or calculate totals. Disabled links require actual behaviour
and semantics in their later component implementation; CSS is not a click guard.
Loading/error announcements and modal focus management belong to the actual later
component, not this CSS library. Never apply `.ow-scope` indiscriminately around
payment widgets or all existing demo content.

## Assets

`functions.php` keeps `kapee-child-style` dependent on `kapee-style` and
`kapee-basic`, then explicitly chains the six CSS modules. Each CSS URL uses a
12-character SHA-256 of its own contents as `ver`; no parent-version coupling or
CSS imports. No new JavaScript or plugin. Assets are front-end only.

Font faces use distinct `OW DM Sans` / `OW Fraunces` names, `font-display: swap`,
and licensed local TTFs already inspected in the approved prototype. Mapping:
font-0 = DM Sans 400; font-1 = DM Sans 600; font-2 = Fraunces italic 500;
font-3 = Fraunces regular 500. Both OFL notices accompany them. Keep the licenses.
No preload: the browser fetches fonts only when a matching face is used. Existing
Kapee font requests remain unchanged. WOFF2 conversion/subsetting and Hindi glyph
coverage are deferred before broad rollout; no conversion tool was installed.
Rename/version a font filename when changing its bytes (CSS version alone does
not invalidate a cached font URL). Review ₹ and required languages with real copy.

To turn off this foundation, reactivate Kapee. See docs/milestone-3a-foundation.md
for the verified recovery path and exact scope of tests.

## Milestone 3B shell

The foundation remains opt-in for page/product content. `inc/shell.php` now renders
the global header/footer through Kapee hooks and registers three WordPress menu
locations. `assets/css/shell.css` and `assets/js/shell.js` own the shell only.
The parent-compatible `header.php` override removes the viewport zoom cap and makes
the main landmark focusable. Compare it against parent `header.php` after updates.

Edit the wordmark via Site Title or Site Identity custom logo. Edit footer copy and
headings in Customizer → O Womaniya shell; edit destinations in Appearance → Menus.
Only approved real destinations belong in these top-level menus. No contact/policy
placeholder pages or mock inventory were added. The existing widgets/menus are
preserved but the old shell does not render them.

The 38px homepage bridge compensates for the retained demo row's negative offset;
remove/review it during the approved homepage implementation. Kapee's outer wrapper
allows visible overflow for sticky positioning; body uses horizontal clip. Do not
reintroduce a scrolling ancestor around the header. Native product purchase controls
and catalogue sidebar access remain available. See `docs/milestone-3b-global-shell.md`
for validation, limitations and the pre-3B recovery path.

Milestone 4A adds opt-in editorial WPBakery components and page-only `editorial.css`.
See `docs/milestone-4a-homepage.md` for draft 1858, owner editing fields, protected
local-only mock images, real WooCommerce query contract and rollback. Never publish
with preview metadata/copy; replace imagery with approved Media Library assets first.
