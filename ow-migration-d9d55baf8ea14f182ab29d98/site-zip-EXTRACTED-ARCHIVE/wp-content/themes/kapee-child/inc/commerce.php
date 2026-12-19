<?php
/** Native Cart/Checkout Blocks presentation and header integration. */
defined( 'ABSPATH' ) || exit;
if ( ! class_exists( 'WooCommerce' ) ) { return; }

function ow_commerce_context() {
	return is_cart() || is_checkout();
}
add_filter( 'body_class', function ( $classes ) {
	if ( ow_commerce_context() ) { $classes[] = 'ow-commerce'; }
	return $classes;
} );
add_action( 'wp', function () {
	if ( ! ow_commerce_context() ) { return; }
	remove_action( 'kapee_page_title', 'kapee_page_title', 10 );
	remove_action( 'kapee_sidebar', 'kapee_get_sidebar', 10 );
}, 1200 );
add_filter( 'the_content', function ( $content ) {
	if ( ! ow_commerce_context() || ! is_main_query() || ! in_the_loop() ) { return $content; }
	$title = is_cart() ? __( 'Your shopping bag', 'kapee-child' ) : ( is_order_received_page() ? __( 'Order received', 'kapee-child' ) : __( 'Checkout', 'kapee-child' ) );
	return '<header class="ow-commerce-heading"><p>' . esc_html__( 'O Womaniya', 'kapee-child' ) . '</p><h1>' . esc_html( $title ) . '</h1></header>' . $content;
}, 8 );
/** Keep the native empty-cart container; omit imported "new products" recommendations. */
add_filter( 'render_block_woocommerce/empty-cart-block', function ( $html ) {
	if ( ! is_cart() ) { return $html; }
	return '<div data-block-name="woocommerce/empty-cart-block" class="wp-block-woocommerce-empty-cart-block ow-empty-bag"><h2>' . esc_html__( 'A little room for something you love.', 'kapee-child' ) . '</h2><p>' . esc_html__( 'Your shopping bag is empty.', 'kapee-child' ) . '</p><a class="ow-button" href="' . esc_url( wc_get_page_permalink( 'shop' ) ) . '">' . esc_html__( 'Explore the collection', 'kapee-child' ) . '</a></div>';
} );
// Cross-sells are optional. Do not surface demo recommendations on the purchasing path.
add_filter( 'render_block_woocommerce/product-collection', function ( $html ) {
	return is_cart() ? '' : $html;
} );
add_action( 'wp_enqueue_scripts', function () {
	if ( ! ow_commerce_context() ) { return; }
	wp_enqueue_style( 'ow-checkout', get_stylesheet_directory_uri() . '/assets/css/checkout.css', array( 'ow-shell' ), ow_asset_version( 'assets/css/checkout.css' ) );
	if ( ! is_order_received_page() && ! is_wc_endpoint_url( 'order-pay' ) ) {
		wp_enqueue_script( 'ow-checkout', get_stylesheet_directory_uri() . '/assets/js/commerce.js', array( 'wp-data', 'wp-i18n', 'wc-blocks-data-store' ), ow_asset_version( 'assets/js/commerce.js' ), true );
	}
}, 10040 );
