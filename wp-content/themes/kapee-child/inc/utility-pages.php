<?php
/** Native account and not-found presentation; no authentication replacement. */
defined( 'ABSPATH' ) || exit;
add_filter( 'body_class', function ( $classes ) {
 if ( is_404() || ( function_exists( 'is_account_page' ) && is_account_page() ) ) { $classes[] = 'ow-utility'; }
 return $classes;
} );
add_action( 'wp_enqueue_scripts', function () {
 if ( is_404() || ( function_exists( 'is_account_page' ) && is_account_page() ) ) {
  wp_enqueue_style( 'ow-utility', get_stylesheet_directory_uri() . '/assets/css/utility-pages.css', array( 'ow-shell' ), ow_asset_version( 'assets/css/utility-pages.css' ) );
 }
}, 10040 );
/** The account navigation does not need an external Gravatar request. */
add_filter( 'pre_get_avatar', function ( $avatar, $id_or_email, $args ) {
 if ( ! is_admin() && function_exists( 'is_account_page' ) && is_account_page() && 128 === (int) ( $args['size'] ?? 0 ) ) {
  return '<span class="ow-account-avatar" aria-hidden="true"><svg viewBox="0 0 24 24" width="48" height="48" fill="none" stroke="currentColor" stroke-width="1.25"><circle cx="12" cy="7" r="4"/><path d="M4 22v-3a8 8 0 0 1 16 0v3"/></svg></span>';
 }
 return $avatar;
}, 10, 3 );
