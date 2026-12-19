<?php
/** Editable WPBakery editorial presentation, with private local-review visual assets. @package Kapee_Child */
if ( ! defined( 'ABSPATH' ) ) { exit; }

function ow_editorial_page() {
	return is_page() && (bool) get_post_meta( get_queried_object_id(), '_ow_editorial_page', true );
}
function ow_editorial_private_preview( $page_id ) {
	$reviewable = in_array( get_post_status( $page_id ), array( 'draft', 'pending', 'private' ), true );
	// Owner-authorized local publication must not expose mock assets on a live site.
	$reviewable = $reviewable || ( 'publish' === get_post_status( $page_id ) && get_post_meta( $page_id, '_ow_local_review', true ) );
	return 'local' === wp_get_environment_type() && $reviewable && current_user_can( 'edit_post', $page_id );
}
function ow_editorial_prepare() {
	if ( ! ow_editorial_page() ) { return; }
	// This page has no sliders. Avoid the plugin's global frontend/admin-bar path here only.
	global $rev_slider_front;
	if ( $rev_slider_front instanceof RevSliderFront ) {
		remove_action( 'wp_enqueue_scripts', array( $rev_slider_front, 'add_actions' ) );
	}
	remove_action( 'wp_enqueue_scripts', array( 'RevSliderFrontGlobal', 'add_global_actions' ) );
	remove_action( 'wp_before_admin_bar_render', array( 'RevSliderFrontGlobal', 'add_admin_menu_nodes' ) );
	remove_action( 'wp_footer', array( 'RevSliderFrontGlobal', 'add_admin_bar' ), 99 );
	if ( ow_editorial_private_preview( get_queried_object_id() ) ) { nocache_headers(); }
}
add_action( 'wp', 'ow_editorial_prepare' );
add_filter( 'body_class', function ( $classes ) { if ( ow_editorial_page() ) { $classes[] = 'ow-editorial-page'; } return $classes; } );
add_action( 'wp_enqueue_scripts', function () {
	if ( ow_editorial_page() ) { wp_enqueue_style( 'ow-editorial', get_stylesheet_directory_uri() . '/assets/css/editorial.css', array( 'ow-shell' ), ow_asset_version( 'assets/css/editorial.css' ) ); }
}, 10030 );
add_action( 'wp_enqueue_scripts', function () {
	if ( ! ow_editorial_page() || ( function_exists( 'vc_is_inline' ) && vc_is_inline() ) ) { return; }
	// Slider wizard styles are queued by vc_before_init even on slider-free pages.
	foreach ( array( 'sr7css', 'revslider-material-icons', 'revslider-basics-css', 'rs-new-plugin-settings', 'rs-color-picker-css', 'revbuilder-ddTP', 'rs-roboto', 'tp-material-icons' ) as $handle ) {
		wp_dequeue_style( $handle );
	}
}, 10040 );

/** Preview assets are private metadata; no anonymous/public image route exists. */
function ow_editorial_preview_image() {
	$page = isset( $_GET['page'] ) ? absint( $_GET['page'] ) : 0;
	$key  = isset( $_GET['asset'] ) ? sanitize_key( wp_unslash( $_GET['asset'] ) ) : '';
	$nonce = isset( $_GET['_wpnonce'] ) ? sanitize_text_field( wp_unslash( $_GET['_wpnonce'] ) ) : '';
	if ( ! ow_editorial_private_preview( $page ) || ! wp_verify_nonce( $nonce, 'ow-preview-image-' . $page ) || ! in_array( $key, array( 'campaign', 'saree', 'suit', 'kurta', 'story' ), true ) ) {
		status_header( 404 ); exit;
	}
	// Studio's request filesystem cannot read host paths outside its site mount.
	// Private post metadata has no REST exposure; only this capability-checked route reads it.
	$assets = get_post_meta( $page, '_ow_preview_assets', true );
	$data = isset( $assets[ $key ] ) ? base64_decode( $assets[ $key ], true ) : false;
	if ( ! $data ) { status_header( 404 ); exit; }
	nocache_headers();
	header( 'Content-Type: image/webp' );
	header( 'X-Content-Type-Options: nosniff' );
	header( 'Content-Length: ' . strlen( $data ) );
	echo $data; // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped -- Raw authenticated WebP response.
	exit;
}
add_action( 'admin_post_ow_editorial_image', 'ow_editorial_preview_image' );
add_action( 'admin_post_nopriv_ow_editorial_image', function () { status_header( 404 ); exit; } );

function ow_editorial_image( $image_id, $mock, $eager = false ) {
	$image_id = absint( $image_id );
	if ( $image_id && wp_attachment_is_image( $image_id ) ) {
		return wp_get_attachment_image( $image_id, 'large', false, array( 'loading' => $eager ? 'eager' : 'lazy', 'fetchpriority' => $eager ? 'high' : 'auto', 'sizes' => '(max-width: 650px) 100vw, 62vw' ) );
	}
	$page = get_queried_object_id();
	if ( ow_editorial_private_preview( $page ) && in_array( $mock, array( 'campaign', 'saree', 'suit', 'kurta', 'story' ), true ) ) {
		$landscape = in_array( $mock, array( 'campaign', 'story' ), true );
		$url = add_query_arg( array( 'action' => 'ow_editorial_image', 'page' => $page, 'asset' => $mock, '_wpnonce' => wp_create_nonce( 'ow-preview-image-' . $page ) ), admin_url( 'admin-post.php' ) );
		return '<img src="' . esc_url( $url ) . '" width="' . ( $landscape ? '1536' : '1024' ) . '" height="' . ( $landscape ? '1024' : '1536' ) . '" loading="' . ( $eager ? 'eager' : 'lazy' ) . '" fetchpriority="' . ( $eager ? 'high' : 'auto' ) . '" alt="' . esc_attr( array( 'campaign' => __( 'AI preview: terracotta saree and ivory suit set in a courtyard; not actual merchandise', 'kapee-child' ), 'saree' => __( 'AI preview: terracotta saree with a striped border; not actual merchandise', 'kapee-child' ), 'suit' => __( 'AI preview: ivory printed suit set; not actual merchandise', 'kapee-child' ), 'kurta' => __( 'AI preview: indigo kurta with light trousers; not actual merchandise', 'kapee-child' ), 'story' => __( 'AI preview: hands arranging textiles; not the actual boutique or team', 'kapee-child' ) )[ $mock ] ) . '"><span class="ow-ed-image-note">' . esc_html__( 'AI visual mockup · preview only', 'kapee-child' ) . '</span>';
	}
	return '<div class="ow-ed-image-placeholder">' . esc_html__( 'Approved photograph to be supplied', 'kapee-child' ) . '</div>';
}
function ow_editorial_link( $link, $label, $class = 'ow-ed-link' ) {
	$data = function_exists( 'vc_build_link' ) ? vc_build_link( $link ) : array( 'url' => '' );
	$url = isset( $data['url'] ) ? $data['url'] : '';
	if ( ! $url || '#' === $url || ! $label ) { return ''; }
	return '<a class="' . esc_attr( $class ) . '" href="' . esc_url( $url ) . '">' . esc_html( $label ) . ' <span aria-hidden="true">↗</span></a>';
}
function ow_editorial_heading( $a, $tag = 'h2' ) {
	$tag = 'h1' === $tag ? 'h1' : 'h2';
	return '<p class="ow-ed-eyebrow">' . esc_html( $a['eyebrow'] ) . '</p><' . $tag . '>' . esc_html( $a['title'] ) . ( empty( $a['accent'] ) ? '' : '<br><em>' . esc_html( $a['accent'] ) . '</em>' ) . '</' . $tag . '>';
}
function ow_editorial_hero( $atts ) {
	$a = shortcode_atts( array( 'eyebrow' => '', 'title' => '', 'accent' => '', 'text' => '', 'image' => 0, 'mock' => '', 'link' => '', 'label' => '', 'caption' => '', 'mobile_x' => 52, 'mobile_y' => 50 ), $atts );
	ob_start(); ?>
	<?php if ( ow_editorial_private_preview( get_queried_object_id() ) ) : ?><p class="ow-ed-preview-notice"><?php esc_html_e( 'Private design preview · temporary AI visuals · no approved merchandise shown', 'kapee-child' ); ?></p><?php endif; ?>
	<section class="ow-ed-hero ow-scope" style="--ow-hero-mobile-x:<?php echo esc_attr( max( 0, min( 100, (float) $a['mobile_x'] ) ) ); ?>%;--ow-hero-mobile-y:<?php echo esc_attr( max( 0, min( 100, (float) $a['mobile_y'] ) ) ); ?>%"><figure><?php echo ow_editorial_image( $a['image'], $a['mock'], true ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?></figure><div class="ow-ed-hero-copy"><?php echo ow_editorial_heading( $a, 'h1' ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?><p><?php echo esc_html( $a['text'] ); ?></p><?php echo ow_editorial_link( $a['link'], $a['label'], 'ow-button' ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?></div></section>
	<?php if ( $a['caption'] ) : ?><div class="ow-ed-caption ow-ed-wrap"><?php echo esc_html( $a['caption'] ); ?></div><?php endif; ?>
	<?php return ob_get_clean();
}
function ow_editorial_categories( $atts ) {
	$defaults = array( 'eyebrow' => '', 'title' => '', 'accent' => '' );
	for ( $i = 1; $i <= 3; $i++ ) { $defaults[ 'category' . $i ] = 0; $defaults[ 'image' . $i ] = 0; $defaults[ 'mock' . $i ] = ''; $defaults[ 'description' . $i ] = ''; }
	$a = shortcode_atts( $defaults, $atts );
	ob_start(); ?><section class="ow-ed-section ow-ed-wrap ow-scope" id="ow-categories"><?php echo ow_editorial_heading( $a ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?><div class="ow-ed-categories">
	<?php for ( $i = 1; $i <= 3; $i++ ) :
		$term = get_term( absint( $a[ 'category' . $i ] ), 'product_cat' );
		if ( ! $term || is_wp_error( $term ) ) { continue; }
		$url = get_term_link( $term ); if ( is_wp_error( $url ) ) { continue; }
		$image = absint( $a[ 'image' . $i ] ) ?: absint( get_term_meta( $term->term_id, 'thumbnail_id', true ) ); ?>
		<a class="ow-ed-category" href="<?php echo esc_url( $url ); ?>"><figure><?php echo ow_editorial_image( $image, $a[ 'mock' . $i ] ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?></figure><div><h3><?php echo esc_html( $term->name ); ?></h3><span><?php esc_html_e( 'Explore', 'kapee-child' ); ?> ↗</span></div><?php if ( $a[ 'description' . $i ] ) : ?><p><?php echo esc_html( $a[ 'description' . $i ] ); ?></p><?php elseif ( ! $term->count ) : ?><p><?php esc_html_e( 'Collection preview · products pending', 'kapee-child' ); ?></p><?php endif; ?></a>
	<?php endfor; ?></div></section><?php return ob_get_clean();
}

/** Native product objects, scoped to the curated categories; never a demo fallback. */
function ow_editorial_query_products( $ids, $limit ) {
	if ( ! function_exists( 'wc_get_products' ) ) { return array(); }
	$slugs = array();
	foreach ( wp_parse_id_list( $ids ) as $id ) { $term = get_term( $id, 'product_cat' ); if ( $term && ! is_wp_error( $term ) ) { $slugs[] = $term->slug; } }
	if ( ! $slugs ) { return array(); }
	$products = wc_get_products( array( 'status' => 'publish', 'visibility' => 'catalog', 'category' => $slugs, 'limit' => max( 1, min( 12, absint( $limit ) ) ), 'orderby' => 'date', 'order' => 'DESC' ) );
	return array_values( array_filter( $products, function ( $product ) { return $product->is_visible(); } ) );
}
function ow_editorial_product_card( $product ) {
	if ( ! $product instanceof WC_Product || ! $product->is_visible() ) { return ''; }
	ob_start(); ?><li class="ow-ed-product"><a href="<?php echo esc_url( $product->get_permalink() ); ?>"><div class="ow-ed-product-image"><?php echo $product->get_image( 'woocommerce_single', array( 'loading' => 'lazy' ) ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped -- WooCommerce image API. ?></div><h3><?php echo esc_html( $product->get_name() ); ?></h3></a><div class="ow-ed-price"><?php echo wp_kses_post( $product->get_price_html() ); ?></div><p class="ow-ed-stock"><?php echo esc_html( ! $product->is_in_stock() ? __( 'Out of stock', 'kapee-child' ) : ( $product->is_on_backorder( 1 ) ? __( 'Available on backorder', 'kapee-child' ) : ( $product->is_type( 'variable' ) ? __( 'Select options to check availability', 'kapee-child' ) : __( 'In stock', 'kapee-child' ) ) ) ); ?></p>
	<?php $colour = $product->get_attribute( 'pa_color' ); if ( $colour ) : ?><p class="ow-ed-colours"><?php echo esc_html( $colour ); ?></p><?php endif; ?>
	<a class="ow-ed-link" href="<?php echo esc_url( $product->get_permalink() ); ?>"><?php echo esc_html( $product->is_type( 'variable' ) ? __( 'Choose options', 'kapee-child' ) : __( 'View details', 'kapee-child' ) ); ?> ↗</a></li><?php return ob_get_clean();
}
function ow_editorial_products( $atts ) {
	$a = shortcode_atts( array( 'eyebrow' => '', 'title' => '', 'accent' => '', 'categories' => '', 'limit' => 4, 'empty_text' => '' ), $atts );
	$products = ow_editorial_query_products( $a['categories'], $a['limit'] );
	ob_start(); ?><section id="ow-arrivals" class="ow-ed-section ow-ed-wrap ow-ed-arrivals ow-scope"><?php echo ow_editorial_heading( $a ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?>
	<?php if ( $products ) : ?><ul class="ow-ed-product-grid"><?php foreach ( $products as $product ) { echo ow_editorial_product_card( $product ); } // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?></ul>
	<?php else : ?><div class="ow-ed-empty"><p class="ow-ed-eyebrow"><?php esc_html_e( 'Preview only', 'kapee-child' ); ?></p><h3><?php esc_html_e( 'A space for your next favourites.', 'kapee-child' ); ?></h3><p><?php echo esc_html( $a['empty_text'] ); ?></p><a class="ow-ed-link" href="#ow-categories"><?php esc_html_e( 'Explore the categories', 'kapee-child' ); ?> <span aria-hidden="true">↗</span></a></div><?php endif; ?></section><?php return ob_get_clean();
}
function ow_editorial_panel( $atts ) {
	$a = shortcode_atts( array( 'style' => 'collection', 'eyebrow' => '', 'title' => '', 'accent' => '', 'text' => '', 'image' => 0, 'mock' => '', 'link' => '', 'label' => '', 'note' => '' ), $atts );
	$style = 'story' === $a['style'] ? 'story' : 'collection';
	ob_start(); ?><section class="ow-ed-section ow-ed-panel ow-ed-<?php echo esc_attr( $style ); ?> ow-scope"><div class="ow-ed-wrap"><figure><?php echo ow_editorial_image( $a['image'], $a['mock'] ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?></figure><div><?php echo ow_editorial_heading( $a ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?><p><?php echo nl2br( esc_html( $a['text'] ) ); ?></p><?php echo ow_editorial_link( $a['link'], $a['label'] ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?><?php if ( $a['note'] ) : ?><p class="ow-ed-note"><?php echo esc_html( $a['note'] ); ?></p><?php endif; ?></div></div></section><?php return ob_get_clean();
}
function ow_editorial_confidence( $atts ) {
	$a = shortcode_atts( array( 'eyebrow' => '', 'title' => '', 'accent' => '', 'items' => '', 'note' => '' ), $atts );
	$items = function_exists( 'vc_param_group_parse_atts' ) ? vc_param_group_parse_atts( $a['items'] ) : array();
	ob_start(); ?><section class="ow-ed-section ow-ed-wrap ow-ed-confidence ow-scope"><?php echo ow_editorial_heading( $a ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?><div class="ow-ed-help-grid">
	<?php foreach ( (array) $items as $i => $item ) : ?><div><span class="ow-ed-eyebrow" aria-hidden="true"><?php echo esc_html( sprintf( '%02d', $i + 1 ) ); ?></span><h3><?php echo esc_html( $item['title'] ?? '' ); ?></h3><p><?php echo esc_html( $item['text'] ?? '' ); ?></p><?php echo ow_editorial_link( $item['link'] ?? '', $item['label'] ?? '' ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?></div><?php endforeach; ?></div><?php if ( $a['note'] ) : ?><p class="ow-ed-note"><?php echo esc_html( $a['note'] ); ?></p><?php endif; ?></section><?php return ob_get_clean();
}
foreach ( array( 'hero', 'categories', 'products', 'panel', 'confidence' ) as $component ) { add_shortcode( 'ow_editorial_' . $component, 'ow_editorial_' . $component ); }
