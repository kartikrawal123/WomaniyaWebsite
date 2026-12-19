<?php
/** A useful not-found route without a demo promotion or duplicate title. */
defined( 'ABSPATH' ) || exit;
remove_action( 'kapee_page_title', 'kapee_page_title', 10 );
get_header(); ?>
<section class="ow-not-found ow-scope">
<p class="ow-utility-eyebrow"><?php esc_html_e( 'O Womaniya · 404', 'kapee-child' ); ?></p>
<h1><?php esc_html_e( 'Let’s find your way back.', 'kapee-child' ); ?></h1>
<p><?php esc_html_e( 'This page could not be found. Explore the collection or search for something you love.', 'kapee-child' ); ?></p>
<?php if ( function_exists( 'get_product_search_form' ) ) { get_product_search_form(); } else { get_search_form(); } ?>
<a class="ow-button" href="<?php echo esc_url( function_exists( 'wc_get_page_permalink' ) ? wc_get_page_permalink( 'shop' ) : home_url( '/' ) ); ?>"><?php esc_html_e( 'Explore the collection', 'kapee-child' ); ?></a>
</section>
<?php get_footer(); ?>
