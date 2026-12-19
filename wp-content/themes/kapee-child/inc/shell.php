<?php
/** Editorial shell; business data and transactions remain native. @package Kapee_Child */
if ( ! defined( 'ABSPATH' ) ) { exit; }

function ow_shell_setup() {
	add_theme_support( 'custom-logo', array( 'height' => 80, 'width' => 300, 'flex-width' => true, 'flex-height' => true ) );
	register_nav_menus( array( 'ow-primary' => __( 'O Womaniya primary (desktop and mobile)', 'kapee-child' ), 'ow-footer-shop' => __( 'O Womaniya footer — Explore', 'kapee-child' ), 'ow-footer-info' => __( 'O Womaniya footer — Information', 'kapee-child' ) ) );
	remove_action( 'kapee_header', 'kapee_template_header', 10 );
	remove_action( 'kapee_footer', 'kapee_template_footer', 10 );
	remove_action( 'kapee_body_bottom', 'kapee_mobile_menu', 20 );
	remove_action( 'kapee_body_bottom', 'kapee_back_to_top', 10 );
	remove_action( 'kapee_body_bottom', 'kapee_search_popup', 25 );
	remove_action( 'kapee_body_bottom', 'kapee_newsletter_popup', 30 );
	remove_action( 'kapee_body_bottom', 'kapee_mobile_bottom_navbar', 40 );
	add_action( 'kapee_header', 'ow_shell_header', 10 );
	add_action( 'kapee_footer', 'ow_shell_footer', 10 );
	add_action( 'kapee_body_bottom', 'ow_shell_drawer', 20 );
}
add_action( 'after_setup_theme', 'ow_shell_setup', 30 );

function ow_shell_assets() {
	wp_enqueue_style( 'ow-shell', get_stylesheet_directory_uri() . '/assets/css/shell.css', array( 'ow-accessibility' ), ow_asset_version( 'assets/css/shell.css' ) );
	wp_enqueue_script( 'ow-shell', get_stylesheet_directory_uri() . '/assets/js/shell.js', array(), ow_asset_version( 'assets/js/shell.js' ), true );
	if ( function_exists( 'WC' ) ) { wp_enqueue_script( 'wc-cart-fragments' ); }
}
add_action( 'wp_enqueue_scripts', 'ow_shell_assets', 10020 );

function ow_shell_body_classes( $classes ) {
	return array_values( array_diff( $classes, array( 'has-mobile-bottom-navbar' ) ) );
}
add_filter( 'body_class', 'ow_shell_body_classes', 100 );

function ow_shell_customize( $customizer ) {
	$customizer->add_section( 'ow_shell', array( 'title' => __( 'O Womaniya shell', 'kapee-child' ) ) );
	foreach ( array( 'tagline' => array( 'Indian wear. Your way.', 'Footer tagline' ), 'location' => array( 'Dungarpur, Rajasthan · India', 'Footer location' ), 'footer_shop_title' => array( 'Explore', 'Footer shop heading' ), 'footer_info_title' => array( 'Your account', 'Footer information heading' ) ) as $key => $setting ) {
		$customizer->add_setting( 'ow_' . $key, array( 'default' => $setting[0], 'sanitize_callback' => 'sanitize_text_field' ) );
		$customizer->add_control( 'ow_' . $key, array( 'label' => $setting[1], 'section' => 'ow_shell', 'type' => 'text' ) );
	}
}
add_action( 'customize_register', 'ow_shell_customize' );

/** Fixed, code-owned SVG paths; never accepts user markup. */
function ow_shell_icon( $name ) {
	$paths = array( 'menu' => '<path d="M3 7h18M3 12h18M3 17h13"/>', 'search' => '<circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/>', 'bag' => '<path d="M5 7h14l1 14H4L5 7Zm3 0V5a4 4 0 0 1 8 0v2"/>', 'account' => '<circle cx="12" cy="7" r="4"/><path d="M4 22v-3a8 8 0 0 1 16 0v3"/>', 'close' => '<path d="m5 5 14 14M19 5 5 19"/>' );
	if ( isset( $paths[ $name ] ) ) {
		echo '<svg viewBox="0 0 24 24" aria-hidden="true" focusable="false">' . $paths[ $name ] . '</svg>'; // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped -- Fixed SVG above.
	}
}
function ow_shell_brand() {
	if ( has_custom_logo() ) { the_custom_logo(); return; }
	?><a class="ow-wordmark" href="<?php echo esc_url( home_url( '/' ) ); ?>"><?php echo esc_html( get_bloginfo( 'name' ) ); ?><span aria-hidden="true">.</span></a><?php
}
function ow_shell_menu( $location, $id ) {
	wp_nav_menu( array( 'theme_location' => $location, 'container' => false, 'menu_id' => $id, 'menu_class' => 'ow-menu', 'depth' => 1, 'fallback_cb' => false ) );
}
function ow_shell_cart_link() {
	if ( ! function_exists( 'WC' ) ) { return ''; }
	$count = WC()->cart ? WC()->cart->get_cart_contents_count() : 0;
	ob_start(); ?>
	<a class="ow-cart-link ow-shell-icon" href="<?php echo esc_url( wc_get_cart_url() ); ?>" aria-label="<?php echo esc_attr( sprintf( _n( 'Shopping bag, %s item', 'Shopping bag, %s items', $count, 'kapee-child' ), number_format_i18n( $count ) ) ); ?>"><?php ow_shell_icon( 'bag' ); ?><span class="ow-cart-count" aria-hidden="true"><?php echo esc_html( number_format_i18n( $count ) ); ?></span></a>
	<?php return ob_get_clean();
}
function ow_shell_cart_fragments( $fragments ) {
	$fragments['a.ow-cart-link'] = ow_shell_cart_link();
	return $fragments;
}
add_filter( 'woocommerce_add_to_cart_fragments', 'ow_shell_cart_fragments' );
function ow_shell_search_form( $id ) {
	?><form class="ow-search-form" role="search" method="get" action="<?php echo esc_url( home_url( '/' ) ); ?>"><label for="<?php echo esc_attr( $id ); ?>"><?php esc_html_e( 'Search products', 'kapee-child' ); ?></label><div><input id="<?php echo esc_attr( $id ); ?>" type="search" name="s" value="<?php echo esc_attr( get_search_query() ); ?>" placeholder="<?php esc_attr_e( 'What are you looking for?', 'kapee-child' ); ?>" required><input type="hidden" name="post_type" value="product"><button class="ow-button" type="submit"><?php esc_html_e( 'Search', 'kapee-child' ); ?></button></div></form><?php
}
function ow_shell_header() {
	?><a class="ow-skip" href="#main-content"><?php esc_html_e( 'Skip to content', 'kapee-child' ); ?></a>
	<header class="ow-site-header ow-scope"><div class="ow-shell-inner">
	<button class="ow-menu-toggle ow-shell-icon" type="button" aria-label="<?php esc_attr_e( 'Open navigation', 'kapee-child' ); ?>" aria-controls="ow-menu-dialog" aria-expanded="false" aria-haspopup="dialog"><?php ow_shell_icon( 'menu' ); ?></button>
	<div class="ow-brand"><?php ow_shell_brand(); ?></div>
	<nav class="ow-desktop-nav" aria-label="<?php esc_attr_e( 'Main navigation', 'kapee-child' ); ?>"><?php ow_shell_menu( 'ow-primary', 'ow-desktop-menu' ); ?></nav>
	<div class="ow-header-actions"><details class="ow-search"><summary class="ow-shell-icon" aria-label="<?php esc_attr_e( 'Search products', 'kapee-child' ); ?>"><?php ow_shell_icon( 'search' ); ?></summary><div class="ow-search-panel"><?php ow_shell_search_form( 'ow-search-query' ); ?></div></details>
	<?php if ( function_exists( 'wc_get_page_permalink' ) ) : ?><a class="ow-account-link ow-shell-icon" href="<?php echo esc_url( wc_get_page_permalink( 'myaccount' ) ); ?>" aria-label="<?php esc_attr_e( 'My account', 'kapee-child' ); ?>"><?php ow_shell_icon( 'account' ); ?></a><?php endif; ?>
	<?php echo ow_shell_cart_link(); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped -- Escaped by renderer. ?>
	</div></div>
	<nav class="ow-mobile-fallback" aria-label="<?php esc_attr_e( 'Mobile navigation', 'kapee-child' ); ?>"><?php ow_shell_menu( 'ow-primary', 'ow-fallback-menu' ); ?></nav>
	</header><?php
}
function ow_shell_drawer() {
	?><dialog id="ow-menu-dialog" class="ow-menu-dialog ow-scope" aria-labelledby="ow-menu-heading"><div class="ow-drawer-top"><h2 id="ow-menu-heading"><?php esc_html_e( 'Explore O Womaniya', 'kapee-child' ); ?></h2><button class="ow-shell-icon ow-menu-close" type="button" aria-label="<?php esc_attr_e( 'Close navigation', 'kapee-child' ); ?>" autofocus><?php ow_shell_icon( 'close' ); ?></button></div>
	<nav aria-label="<?php esc_attr_e( 'Mobile primary navigation', 'kapee-child' ); ?>"><?php ow_shell_menu( 'ow-primary', 'ow-drawer-menu' ); ?></nav>
	<?php ow_shell_search_form( 'ow-drawer-query' ); ?>
	<?php if ( function_exists( 'wc_get_page_permalink' ) ) : ?><a class="ow-drawer-account" href="<?php echo esc_url( wc_get_page_permalink( 'myaccount' ) ); ?>"><?php esc_html_e( 'My account', 'kapee-child' ); ?> <span aria-hidden="true">↗</span></a><?php endif; ?>
	<p class="ow-drawer-note"><?php echo esc_html( get_theme_mod( 'ow_location', 'Dungarpur, Rajasthan · India' ) ); ?></p></dialog><?php
}
function ow_shell_footer() {
	?><footer class="ow-site-footer ow-scope"><div class="ow-footer-main ow-shell-inner"><div class="ow-footer-brand"><?php ow_shell_brand(); ?><p><?php echo esc_html( get_theme_mod( 'ow_tagline', 'Indian wear. Your way.' ) ); ?></p><span><?php echo esc_html( get_theme_mod( 'ow_location', 'Dungarpur, Rajasthan · India' ) ); ?></span></div>
	<?php foreach ( array( 'ow-footer-shop' => get_theme_mod( 'ow_footer_shop_title', __( 'Explore', 'kapee-child' ) ), 'ow-footer-info' => get_theme_mod( 'ow_footer_info_title', __( 'Your account', 'kapee-child' ) ) ) as $location => $label ) : if ( ! has_nav_menu( $location ) ) { continue; } ?>
	<nav aria-label="<?php echo esc_attr( $label ); ?>"><h2><?php echo esc_html( $label ); ?></h2><?php ow_shell_menu( $location, $location . '-menu' ); ?></nav><?php endforeach; ?>
	</div>
	<div class="ow-footer-bottom ow-shell-inner"><span><?php echo esc_html( get_bloginfo( 'name' ) ); ?></span><a href="#main-content"><?php esc_html_e( 'Back to content', 'kapee-child' ); ?> <span aria-hidden="true">↑</span></a></div></footer><?php
}

/** Keep Kapee's mobile catalogue filter trigger when its duplicate bottom bar is absent. */
function ow_shell_catalogue_navigation( $enabled ) {
	if ( function_exists( 'is_shop' ) && ( is_shop() || is_product_taxonomy() || is_search() ) ) {
		return 0;
	}
	return $enabled;
}
add_filter( 'kapee_get_option_mobile-bottom-navbar', 'ow_shell_catalogue_navigation' );

/** The same menu appears in desktop, fallback and drawer; keep HTML IDs unique. */
function ow_shell_menu_item_id( $id, $item, $args ) {
	if ( isset( $args->theme_location ) && 0 === strpos( $args->theme_location, 'ow-' ) ) {
		return sanitize_html_class( $args->menu_id ) . '-item-' . absint( $item->ID );
	}
	return $id;
}
add_filter( 'nav_menu_item_id', 'ow_shell_menu_item_id', 10, 3 );
