<?php
/**
 * Child override: Kapee 1.7.6 header; zoom, main focus target and pre-paint enhancement detection.
 *
 * @author 	PressLayouts
 * @package kapee
 * @since 1.0.0
 */

?><!DOCTYPE html>
<?php do_action( 'kapee_before_html' ); ?>
<html <?php language_attributes(); ?>>
<head>
	<?php // Detect supported navigation before first paint; no-JS keeps the fallback menu.
	wp_print_inline_script_tag( "if ('HTMLDialogElement' in window && typeof HTMLDialogElement.prototype.showModal === 'function') { document.documentElement.classList.add('ow-js'); }", array( 'id' => 'ow-enhancement-detection' ) ); ?>
	<?php do_action( 'kapee_head_top' ); ?>
	<meta charset="<?php bloginfo( 'charset' ); ?>" />
	<meta name="viewport" content="width=device-width, initial-scale=1" />
	<link rel="profile" href="<?php echo kapee_get_protocol();?>//gmpg.org/xfn/11" />
	<?php do_action( 'kapee_head_bottom' ); ?>
	<?php wp_head(); ?>
</head>
<?php do_action( 'kapee_before_body' ); ?>
<body <?php body_class(); ?>>
	<?php wp_body_open(); ?>
	<?php do_action( 'kapee_body_top' ); ?>

	<div id="page" class="site-wrapper">

		<?php
		/**
		 * Hook: kapee_header.
		 *
		 * @hooked kapee_template_header- 10
		 */
		do_action( 'kapee_header' );
		?>

		<?php
		/**
		 * Hook: kapee_page_title.
		 *
		 * @hooked kapee_template_page_title - 10
		 */
		do_action( 'kapee_page_title' );
		?>

		<main tabindex="-1" id="main-content" class="site-content">

			<?php do_action( 'kapee_site_content_top' ); ?>

			<div class="container">
				<div class="row <?php kapee_sidebar_reverse(); ?>">
