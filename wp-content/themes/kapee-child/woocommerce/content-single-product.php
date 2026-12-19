<?php
/** Curated product composition. Native WooCommerce forms, gallery and data APIs. */
defined( 'ABSPATH' ) || exit;
global $product;
if ( ! ow_catalogue_product( $product->get_id() ) ) { include get_template_directory() . '/woocommerce/content-single-product.php'; return; }
do_action( 'woocommerce_before_single_product' );
if ( post_password_required() ) { echo get_the_password_form(); return; } // phpcs:ignore WordPress.Security.EscapeOutput.OutputNotEscaped
?>
<article id="product-<?php the_ID(); ?>" <?php wc_product_class( 'ow-product-page ow-scope', $product ); ?>>
<?php woocommerce_breadcrumb(); ?>
<div class="ow-product-layout"><header class="ow-product-heading"><?php woocommerce_template_single_title(); woocommerce_template_single_price(); ?></header>
<?php $ow_gallery_count = $product->get_image_id() ? 1 + count( $product->get_gallery_image_ids() ) : 0; ?>
<div class="ow-product-gallery<?php echo $ow_gallery_count > 1 ? ' ow-has-thumbnails' : ''; ?>">
<?php woocommerce_show_product_images(); ?>
<?php if ( $ow_gallery_count ) : ?>
<div class="ow-gallery-tools">
<button type="button" class="ow-gallery-enlarge" aria-haspopup="dialog" disabled><?php esc_html_e( 'Enlarge image', 'kapee-child' ); ?></button>
<?php if ( $ow_gallery_count > 1 ) : ?>
<div class="ow-gallery-controls"><button type="button" aria-label="<?php esc_attr_e( 'Previous product image', 'kapee-child' ); ?>" disabled>←</button><span aria-live="polite"><?php echo esc_html( sprintf( __( 'Image %1$d of %2$d', 'kapee-child' ), 1, $ow_gallery_count ) ); ?></span><button type="button" aria-label="<?php esc_attr_e( 'Next product image', 'kapee-child' ); ?>" disabled>→</button></div>
<?php endif; ?></div><?php endif; ?></div>
<div class="summary entry-summary"><?php do_action( 'woocommerce_single_product_summary' ); ?></div></div>
<section class="ow-product-details" aria-label="<?php esc_attr_e( 'Garment information', 'kapee-child' ); ?>">
<?php if ( $product->get_description() ) : ?><details open><summary><?php esc_html_e( 'Details, measurements and care', 'kapee-child' ); ?></summary><div><?php the_content(); ?></div></details><?php endif; ?>
<?php if ( $product->has_attributes() || $product->has_dimensions() || $product->has_weight() ) : ?><details open><summary><?php esc_html_e( 'Product specifications', 'kapee-child' ); ?></summary><?php wc_display_product_attributes( $product ); ?></details><?php endif; ?>
</section>
<?php $related = array_filter( wc_get_related_products( $product->get_id(), 12 ), 'ow_catalogue_product' );
if ( $related ) : ?><section class="ow-related"><h2><?php esc_html_e( 'More to explore', 'kapee-child' ); ?></h2><ul class="ow-catalogue-grid"><?php foreach ( array_slice( $related, 0, 4 ) as $id ) { ow_catalogue_card( wc_get_product( $id ) ); } ?></ul></section><?php endif; ?>
</article>
<?php do_action( 'woocommerce_after_single_product' ); ?>
