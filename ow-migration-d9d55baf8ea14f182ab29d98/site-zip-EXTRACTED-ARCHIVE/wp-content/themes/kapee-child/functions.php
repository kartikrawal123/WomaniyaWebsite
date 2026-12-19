<?php
/**
 * O Womaniya design foundation for the Kapee child theme.
 *
 * @package Kapee_Child
 */

if ( ! defined( 'ABSPATH' ) ) {
	exit;
}

/**
 * Version each asset by its contents so cache keys survive deployment timestamps.
 *
 * @param string $relative_path Theme-relative asset path, supplied by code only.
 * @return string
 */
function ow_asset_version( $relative_path ) {
	$path = get_stylesheet_directory() . '/' . $relative_path;
	return is_readable( $path ) ? substr( hash_file( 'sha256', $path ), 0, 12 ) : wp_get_theme()->get( 'Version' );
}

/** Load the foundation after Kapee and its generated option styles. */
function kapee_child_enqueue_styles() {
	$uri = get_stylesheet_directory_uri();
	wp_enqueue_style( 'kapee-child-style', $uri . '/style.css', array( 'kapee-style', 'kapee-basic' ), ow_asset_version( 'style.css' ) );
	$dependency = 'kapee-child-style';
	foreach ( array( 'tokens', 'typography', 'layout', 'controls', 'commerce', 'accessibility' ) as $module ) {
		$path   = 'assets/css/' . $module . '.css';
		$handle = 'ow-' . $module;
		wp_enqueue_style( $handle, $uri . '/' . $path, array( $dependency ), ow_asset_version( $path ) );
		$dependency = $handle;
	}
}
add_action( 'wp_enqueue_scripts', 'kapee_child_enqueue_styles', 10010 );

/**
 * Namespace styles without changing existing builder or commerce markup.
 *
 * @param string[] $classes Existing body classes.
 * @return string[]
 */
function ow_foundation_body_class( $classes ) {
	$classes[] = 'ow-foundation';
	return $classes;
}
add_filter( 'body_class', 'ow_foundation_body_class' );

require_once get_stylesheet_directory() . '/inc/shell.php';

require_once get_stylesheet_directory() . '/inc/editorial.php';
require_once get_stylesheet_directory() . '/inc/editorial-builder.php';

require_once get_stylesheet_directory() . '/inc/catalogue.php';

require_once get_stylesheet_directory() . '/inc/commerce.php';

require_once get_stylesheet_directory() . '/inc/information.php';

require_once get_stylesheet_directory() . '/inc/utility-pages.php';
