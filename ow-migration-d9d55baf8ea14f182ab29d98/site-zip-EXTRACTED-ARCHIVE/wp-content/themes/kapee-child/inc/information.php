<?php
/** Presentation for explicitly assigned information pages only. */
defined( 'ABSPATH' ) || exit;
add_action( 'wp', function () {
	if ( is_page_template( 'page-templates/information.php' ) ) { remove_action( 'kapee_page_title', 'kapee_page_title', 10 ); }
}, 1200 );
add_action( 'wp_enqueue_scripts', function () {
	if ( is_page_template( 'page-templates/information.php' ) ) {
		wp_enqueue_style( 'ow-information', get_stylesheet_directory_uri() . '/assets/css/information.css', array( 'ow-shell' ), ow_asset_version( 'assets/css/information.css' ) );
	}
}, 10040 );
