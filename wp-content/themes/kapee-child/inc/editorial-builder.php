<?php
/** WPBakery editing controls for editorial presentation. @package Kapee_Child */
if ( ! defined( 'ABSPATH' ) ) { exit; }
add_action( 'vc_before_init', function () {
	if ( ! function_exists( 'vc_map' ) ) { return; }
	$field = function ( $name, $label, $type = 'textfield', $extra = array() ) { return array_merge( array( 'type' => $type, 'heading' => $label, 'param_name' => $name ), $extra ); };
	$heading = array( $field( 'eyebrow', 'Eyebrow' ), $field( 'title', 'Heading', 'textfield', array( 'admin_label' => true ) ), $field( 'accent', 'Italic heading line' ) );
	$image = function ( $suffix = '' ) use ( $field ) { return array( $field( 'image' . $suffix, 'Photograph', 'attach_image' ), $field( 'mock' . $suffix, 'Private draft visual fallback', 'dropdown', array( 'value' => array( 'None' => '', 'Campaign' => 'campaign', 'Saree' => 'saree', 'Suit set' => 'suit', 'Kurta' => 'kurta', 'Textiles' => 'story' ), 'description' => 'Local authenticated drafts only. A selected Media Library image always takes precedence.' ) ) ); };
	$link = array( $field( 'link', 'Destination', 'vc_link' ), $field( 'label', 'Link label' ) );
	$maps = array();
	$maps['hero'] = array_merge( $heading, array( $field( 'text', 'Description', 'textarea' ) ), $image(), $link, array( $field( 'caption', 'Campaign caption' ), $field( 'mobile_x', 'Mobile image position: horizontal %', 'textfield', array( 'std' => '52', 'description' => '0 = left, 50 = centre, 100 = right. Values are bounded to 0–100.' ) ), $field( 'mobile_y', 'Mobile image position: vertical %', 'textfield', array( 'std' => '50', 'description' => '0 = top, 50 = centre, 100 = bottom. Preview at 360 and 390px after changing.' ) ) ) );
	$maps['categories'] = $heading;
	$terms = get_terms( array( 'taxonomy' => 'product_cat', 'hide_empty' => false ) );
	$choices = array( 'Select category' => 0 );
	if ( ! is_wp_error( $terms ) ) { foreach ( $terms as $term ) { $choices[ $term->name . ' (#' . $term->term_id . ')' ] = $term->term_id; } }
	for ( $i = 1; $i <= 3; $i++ ) { $maps['categories'] = array_merge( $maps['categories'], array( $field( 'category' . $i, 'Category ' . $i, 'dropdown', array( 'value' => $choices, 'description' => 'Name and destination come from Products → Categories.' ) ) ), $image( $i ), array( $field( 'description' . $i, 'Category ' . $i . ' supporting copy', 'textarea' ) ) ); }
	$maps['products'] = array_merge( $heading, array( $field( 'categories', 'Approved product category IDs', 'textfield', array( 'description' => 'Comma-separated IDs. Newest published catalogue-visible products only; no fallback inventory.' ) ), $field( 'limit', 'Maximum products', 'dropdown', array( 'value' => array( 4, 8, 12 ) ) ), $field( 'empty_text', 'Empty catalogue explanation', 'textarea' ) ) );
	$maps['panel'] = array_merge( array( $field( 'style', 'Composition', 'dropdown', array( 'value' => array( 'Collection' => 'collection', 'Story' => 'story' ) ) ) ), $heading, array( $field( 'text', 'Description', 'textarea' ) ), $image(), $link, array( $field( 'note', 'Preview or editorial note', 'textarea' ) ) );
	$maps['confidence'] = array_merge( $heading, array( $field( 'items', 'Information topics', 'param_group', array( 'params' => array_merge( array( $field( 'title', 'Title' ), $field( 'text', 'Description', 'textarea' ) ), $link ) ) ), $field( 'note', 'Section note', 'textarea' ) ) );
	foreach ( $maps as $key => $params ) { vc_map( array( 'name' => 'O Womaniya — ' . ucfirst( $key ), 'base' => 'ow_editorial_' . $key, 'category' => 'O Womaniya', 'params' => $params ) ); }
} );
