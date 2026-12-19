<?php
/** Native WooCommerce main-query archive; no parallel catalogue query. */
defined( 'ABSPATH' ) || exit;
get_header( 'shop' ); ?>
<div class="ow-catalogue-content ow-scope">
<?php woocommerce_output_all_notices(); ?>
<header class="ow-collection-heading"><div><p class="ow-catalogue-eyebrow"><?php esc_html_e( 'O Womaniya · The wardrobe edit', 'kapee-child' ); ?></p><h1><?php echo is_search() ? esc_html( sprintf( __( 'Results for “%s”', 'kapee-child' ), get_search_query() ) ) : esc_html( is_shop() ? __( 'Shop all', 'kapee-child' ) : woocommerce_page_title( false ) ); ?></h1>
<?php if ( is_product_taxonomy() ) { echo wp_kses_post( wpautop( get_queried_object()->description ) ); } ?></div>
<?php if ( is_product_taxonomy() && ( $image_id = get_term_meta( get_queried_object_id(), 'thumbnail_id', true ) ) ) { echo wp_get_attachment_image( $image_id, 'large', false, array( 'class' => 'ow-category-hero', 'loading' => 'eager' ) ); } // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped ?>
</header>
<?php ow_catalogue_navigation(); ow_catalogue_filters(); ?>
<div class="ow-catalogue-toolbar"><?php woocommerce_result_count(); woocommerce_catalog_ordering(); ?></div>
<?php if ( woocommerce_product_loop() ) : ?><ul class="ow-catalogue-grid">
<?php while ( have_posts() ) : the_post(); global $product; ow_catalogue_card( $product ); endwhile; ?>
</ul><?php woocommerce_pagination(); ?>
<?php else : ?><section class="ow-catalogue-empty"><p class="ow-catalogue-eyebrow"><?php esc_html_e( 'A considered collection', 'kapee-child' ); ?></p><h2><?php esc_html_e( 'Nothing to show just yet.', 'kapee-child' ); ?></h2><p><?php esc_html_e( 'No products match this selection. Try another category or clear your filters.', 'kapee-child' ); ?></p><a class="ow-button" href="<?php echo esc_url( wc_get_page_permalink( 'shop' ) ); ?>"><?php esc_html_e( 'Browse all categories', 'kapee-child' ); ?></a></section><?php endif; ?>
</div>
<?php get_footer( 'shop' ); ?>
