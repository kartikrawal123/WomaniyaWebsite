<?php
/** Curated catalogue presentation. Product data remains entirely native WooCommerce. */
defined( 'ABSPATH' ) || exit;
if ( ! class_exists( 'WooCommerce' ) ) { return; }

function ow_catalogue_terms() {
	$terms = array();
	foreach ( array( 'sarees', 'suit-sets', 'kurtas' ) as $slug ) {
		$term = get_term_by( 'slug', $slug, 'product_cat' );
		if ( $term ) { $terms[] = $term; }
	}
	return $terms;
}
function ow_catalogue_ids() {
	$ids = array();
	foreach ( ow_catalogue_terms() as $term ) {
		$ids[] = $term->term_id;
		$children = get_term_children( $term->term_id, 'product_cat' );
		if ( ! is_wp_error( $children ) ) { $ids = array_merge( $ids, $children ); }
	}
	return array_map( 'absint', $ids );
}
function ow_catalogue_product( $id ) {
	$ids = ow_catalogue_ids();
	return $ids && has_term( $ids, 'product_cat', $id );
}
function ow_catalogue_archive() {
	return is_shop() || is_product_taxonomy() || ( is_search() && 'product' === get_query_var( 'post_type' ) );
}
function ow_catalogue_context() {
	return ow_catalogue_archive() || ( is_product() && ow_catalogue_product( get_queried_object_id() ) );
}
/** Scope browsing/search, not admin inventory, orders, old homepage shortcodes or direct demo URLs. */
add_action( 'pre_get_posts', function ( $query ) {
	if ( is_admin() || ! $query->is_main_query() ) { return; }
	if ( ! $query->is_post_type_archive( 'product' ) && ! $query->is_tax( get_object_taxonomies( 'product' ) ) && ! ( $query->is_search() && 'product' === $query->get( 'post_type' ) ) ) { return; }
	$tax = (array) $query->get( 'tax_query' );
	$tax[] = array( 'taxonomy' => 'product_cat', 'field' => 'term_id', 'terms' => ow_catalogue_ids() ?: array( 0 ), 'operator' => 'IN' );
	$query->set( 'tax_query', array( 'relation' => 'AND', $tax ) );
	$query->set( 'posts_per_page', 12 );
	if ( isset( $_GET['ow_stock'] ) && 'instock' === sanitize_key( wp_unslash( $_GET['ow_stock'] ) ) ) {
		$meta = (array) $query->get( 'meta_query' );
		$meta[] = array( 'key' => '_stock_status', 'value' => 'instock' );
		$query->set( 'meta_query', $meta );
	}
}, 99 );
add_filter( 'template_include', function ( $template ) {
	return ow_catalogue_archive() ? get_stylesheet_directory() . '/woocommerce/archive-product.php' : $template;
}, 99 );
add_filter( 'body_class', function ( $classes ) {
	if ( ow_catalogue_context() ) {
		$classes[] = 'ow-catalogue';
		$classes = array_diff( $classes, array( 'kapee-catalog-ajax-filter', 'has-sticky-add-to-cart', 'has-single-product-quick-buy' ) );
	}
	return $classes;
}, 100 );
add_action( 'wp', function () {
	if ( ! ow_catalogue_context() ) { return; }
	remove_action( 'kapee_page_title', 'kapee_page_title', 10 );
	remove_action( 'woocommerce_before_main_content', 'kapee_output_content_wrapper', 10 );
	remove_action( 'woocommerce_after_main_content', 'kapee_output_content_wrapper_end', 10 );
	remove_action( 'woocommerce_sidebar', 'woocommerce_get_sidebar', 10 );
	remove_action( 'kapee_body_bottom', 'kapee_canvas_sidebar', 60 );
	remove_action( 'kapee_body_bottom', 'kapee_sticky_add_to_cart_button', 70 );
	if ( is_product() ) {
		// Remove identified theme-only upsell/urgency/duplicate summary decorations; keep WC hooks.
		global $wp_filter;
		foreach ( array( 'woocommerce_single_product_summary', 'woocommerce_after_add_to_cart_button', 'woocommerce_before_single_product' ) as $hook ) {
			foreach ( ( $wp_filter[ $hook ]->callbacks ?? array() ) as $priority => $callbacks ) {
				foreach ( $callbacks as $callback ) {
					$fn = $callback['function'];
					if ( ( is_string( $fn ) && str_starts_with( $fn, 'kapee_' ) ) || ( is_array( $fn ) && is_object( $fn[0] ) && str_contains( get_class( $fn[0] ), 'YITH' ) ) ) { remove_action( $hook, $fn, $priority ); }
				}
			}
		}
		remove_action( 'woocommerce_single_product_summary', 'woocommerce_template_single_title', 5 );
		remove_action( 'woocommerce_single_product_summary', 'woocommerce_template_single_price', 10 );
		remove_action( 'woocommerce_single_product_summary', 'woocommerce_template_single_rating', 8 );
		remove_action( 'woocommerce_single_product_summary', 'woocommerce_output_product_data_tabs', 57 );
		remove_action( 'wp_head', 'kapee_wcwl_settings', 10 );
		remove_filter( 'woocommerce_get_stock_html', 'kapee_hide_in_stock_message', 10 );
		remove_filter( 'woocommerce_get_availability', 'kapee_get_products_availability', 1 );
		remove_filter( 'woocommerce_product_tabs', 'kapee_product_tabs', 90 );
		remove_action( 'woocommerce_before_quantity_input_field', 'kapee_quantity_button_minus', 10 );
		remove_action( 'woocommerce_after_quantity_input_field', 'kapee_quantity_button_plus', 10 );
		add_theme_support( 'wc-product-gallery-slider' );
		add_theme_support( 'wc-product-gallery-lightbox' );
	}
}, 1200 );
/** Use the current native WC gallery/forms rather than copy them into the child. */
add_filter( 'woocommerce_locate_template', function ( $template, $name ) {
	if ( is_product() && ow_catalogue_product( get_queried_object_id() ) && ( in_array( $name, array( 'single-product/product-image.php', 'single-product/product-thumbnails.php', 'single-product/add-to-cart/variable.php', 'single-product/add-to-cart/simple.php', 'single-product/add-to-cart/variation-add-to-cart-button.php', 'single-product/add-to-cart/variation.php', 'global/quantity-input.php' ), true ) ) ) {
		return WC()->plugin_path() . '/templates/' . $name;
	}
	return $template;
}, 99, 2 );
add_action( 'wp_enqueue_scripts', function () {
	if ( ! ow_catalogue_context() ) { return; }
	wp_enqueue_style( 'ow-catalogue', get_stylesheet_directory_uri() . '/assets/css/catalogue.css', array( 'ow-shell' ), ow_asset_version( 'assets/css/catalogue.css' ) );
	wp_enqueue_script( 'ow-catalogue', get_stylesheet_directory_uri() . '/assets/js/catalogue.js', array( 'jquery' ), ow_asset_version( 'assets/js/catalogue.js' ), true );
	if ( is_product() ) { wp_enqueue_script( 'wc-single-product' ); wp_enqueue_script( 'wc-add-to-cart-variation' ); }
}, 10030 );
function ow_catalogue_navigation() {
	echo '<nav class="ow-cat-nav" aria-label="' . esc_attr__( 'Product categories', 'kapee-child' ) . '">';
	$links = array( array( 'label' => __( 'Shop all', 'kapee-child' ), 'url' => wc_get_page_permalink( 'shop' ), 'current' => is_shop() ) );
	foreach ( ow_catalogue_terms() as $term ) { $links[] = array( 'label' => $term->name, 'url' => get_term_link( $term ), 'current' => is_product_category( $term->term_id ) ); }
	foreach ( $links as $link ) {
		echo '<a href="' . esc_url( $link['url'] ) . '"' . ( $link['current'] ? ' aria-current="page"' : '' ) . '>' . esc_html( $link['label'] ) . '</a>';
	}
	echo '</nav>';
}
function ow_catalogue_filters() {
	$base = is_product_taxonomy() ? get_term_link( get_queried_object() ) : wc_get_page_permalink( 'shop' );
	$eligible = wc_get_products( array( 'status' => 'publish', 'visibility' => 'catalog', 'category' => wp_list_pluck( ow_catalogue_terms(), 'slug' ), 'limit' => -1, 'return' => 'ids' ) );
	$value = function ( $key ) { return isset( $_GET[ $key ] ) ? sanitize_text_field( wp_unslash( $_GET[ $key ] ) ) : ''; };
	?><details class="ow-filters" <?php if ( array_filter( array_map( $value, array( 'filter_color', 'filter_size', 'min_price', 'max_price', 'ow_stock' ) ) ) ) { echo 'open'; } ?>><summary><?php esc_html_e( 'Filter your selection', 'kapee-child' ); ?></summary><p class="ow-filter-help"><?php esc_html_e( 'Filters match product options. Select your size and colour on the product page to check that combination’s availability.', 'kapee-child' ); ?></p><form method="get" action="<?php echo esc_url( $base ); ?>">
	<?php if ( is_search() ) : ?><input type="hidden" name="s" value="<?php echo esc_attr( get_search_query() ); ?>"><input type="hidden" name="post_type" value="product"><?php endif; ?>
	<?php if ( $value( 'orderby' ) ) : ?><input type="hidden" name="orderby" value="<?php echo esc_attr( $value( 'orderby' ) ); ?>"><?php endif; ?>
	<?php foreach ( array( 'color' => __( 'Colour', 'kapee-child' ), 'size' => __( 'Size', 'kapee-child' ), 'fabric' => __( 'Fabric', 'kapee-child' ) ) as $slug => $label ) :
		if ( ! taxonomy_exists( 'pa_' . $slug ) ) { continue; }
		$terms = get_terms( array( 'taxonomy' => 'pa_' . $slug, 'hide_empty' => true, 'object_ids' => $eligible ?: array( 0 ) ) );
		?><label><?php echo esc_html( $label ); ?><select name="filter_<?php echo esc_attr( $slug ); ?>"><option value=""><?php esc_html_e( 'Any', 'kapee-child' ); ?></option><?php foreach ( $terms as $term ) : ?><option value="<?php echo esc_attr( $term->slug ); ?>" <?php selected( $value( 'filter_' . $slug ), $term->slug ); ?>><?php echo esc_html( $term->name ); ?></option><?php endforeach; ?></select></label><?php endforeach; ?>
	<label><?php esc_html_e( 'Minimum price (₹)', 'kapee-child' ); ?><input type="number" min="0" step="any" name="min_price" value="<?php echo esc_attr( $value( 'min_price' ) ); ?>"></label>
	<label><?php esc_html_e( 'Maximum price (₹)', 'kapee-child' ); ?><input type="number" min="0" step="any" name="max_price" value="<?php echo esc_attr( $value( 'max_price' ) ); ?>"></label>
	<label><?php esc_html_e( 'Availability', 'kapee-child' ); ?><select name="ow_stock"><option value=""><?php esc_html_e( 'All stock states', 'kapee-child' ); ?></option><option value="instock" <?php selected( $value( 'ow_stock' ), 'instock' ); ?>><?php esc_html_e( 'In stock', 'kapee-child' ); ?></option></select></label>
	<button class="ow-button" type="submit"><?php esc_html_e( 'Apply filters', 'kapee-child' ); ?></button><a class="ow-clear" href="<?php echo esc_url( $base ); ?>"><?php esc_html_e( 'Clear filters', 'kapee-child' ); ?></a></form></details><?php
}
function ow_catalogue_card( $product ) {
	if ( ! $product instanceof WC_Product || ! $product->is_visible() ) { return; }
	?><li class="ow-product-card"><a href="<?php echo esc_url( $product->get_permalink() ); ?>"><div class="ow-product-photo"><?php echo $product->get_image( 'woocommerce_single', array( 'loading' => 'lazy' ) ); // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?></div><h2><?php echo esc_html( $product->get_name() ); ?></h2></a><div class="ow-product-price"><?php echo wp_kses_post( $product->get_price_html() ); ?></div><p class="ow-product-stock"><?php echo esc_html( ! $product->is_in_stock() ? __( 'Out of stock', 'kapee-child' ) : ( $product->is_on_backorder( 1 ) ? __( 'Available on backorder', 'kapee-child' ) : ( $product->is_type( 'variable' ) ? __( 'Select options to check availability', 'kapee-child' ) : __( 'In stock', 'kapee-child' ) ) ) ); ?></p><?php if ( $product->get_attribute( 'pa_color' ) ) : ?><p class="ow-product-colour"><?php echo esc_html( $product->get_attribute( 'pa_color' ) ); ?></p><?php endif; ?><a class="ow-product-link" href="<?php echo esc_url( $product->get_permalink() ); ?>"><?php echo esc_html( $product->is_type( 'variable' ) ? __( 'Choose options', 'kapee-child' ) : __( 'View details', 'kapee-child' ) ); ?> <span aria-hidden="true">↗</span></a></li><?php
}

add_filter( 'woocommerce_catalog_orderby', function ( $options ) {
	if ( ow_catalogue_archive() ) { unset( $options['popularity'], $options['rating'] ); }
	return $options;
} );

/** Preserve native stock language for curated variants, including AJAX-loaded options. */
add_action( 'after_setup_theme', function () {
 remove_filter( 'woocommerce_get_availability', 'kapee_get_products_availability', 1 );
 add_filter( 'woocommerce_get_availability', function ( $availability, $product ) {
  $id = $product->is_type( 'variation' ) ? $product->get_parent_id() : $product->get_id();
  if ( ow_catalogue_product( $id ) || ! function_exists( 'kapee_get_products_availability' ) ) { return $availability; }
  return kapee_get_products_availability( $availability, $product );
 }, 1, 2 );
}, 10000 );
