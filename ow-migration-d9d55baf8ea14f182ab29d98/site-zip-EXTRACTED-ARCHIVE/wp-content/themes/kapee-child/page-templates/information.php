<?php
/**
 * Template Name: O Womaniya — Information
 * Template Post Type: page
 */
defined( 'ABSPATH' ) || exit;
get_header();
while ( have_posts() ) : the_post(); ?>
<article <?php post_class( 'ow-information-page ow-scope' ); ?>>
<header class="ow-information-heading"><p><?php esc_html_e( 'O Womaniya · Dungarpur', 'kapee-child' ); ?></p><h1><?php the_title(); ?></h1></header>
<div class="ow-information-content"><?php the_content(); ?></div>
</article>
<?php endwhile;
get_footer();
