<?php
define( 'WP_CACHE', true );

/**
 * The base configuration for WordPress
 *
 * The wp-config.php creation script uses this file during the installation.
 * You don't have to use the web site, you can copy this file to "wp-config.php"
 * and fill in the values.
 *
 * This file contains the following configurations:
 *
 * * Database settings
 * * Secret keys
 * * Database table prefix
 * * Localized language
 * * ABSPATH
 *
 * @link https://wordpress.org/support/article/editing-wp-config-php/
 *
 * @package WordPress
 */

// ** Database settings - You can get this info from your web host ** //
/** The name of the database for WordPress */
define( 'DB_NAME', 'u440647769_t6bvP' );

/** Database username */
define( 'DB_USER', 'u440647769_eofrx' );

/** Database password */
define( 'DB_PASSWORD', '4eJhXoZVRD' );

/** Database hostname */
define( 'DB_HOST', '127.0.0.1' );

/** Database charset to use in creating database tables. */
define( 'DB_CHARSET', 'utf8' );

/** The database collate type. Don't change this if in doubt. */
define( 'DB_COLLATE', '' );

/**#@+
 * Authentication unique keys and salts.
 *
 * Change these to different unique phrases! You can generate these using
 * the {@link https://api.wordpress.org/secret-key/1.1/salt/ WordPress.org secret-key service}.
 *
 * You can change these at any point in time to invalidate all existing cookies.
 * This will force all users to have to log in again.
 *
 * @since 2.6.0
 */
define( 'AUTH_KEY',          'Zx#ol?=Q TA$sn?=x!|D6#^y1bQ,;~TYOU1,y][Ye} wTZ a#j+9LeU*kku>.Dpd' );
define( 'SECURE_AUTH_KEY',   '!+}.2:@wS8T0Z#Cj^]qkbZk+!grjUeUf;C>e=}<]WG&fvjv+t9v`bz4+-S3&>TzK' );
define( 'LOGGED_IN_KEY',     'Z7!Gr/>[QPO<k/|qVG ~{wW:)]M.6U$4=FfC7<@N<Sxl(@W3J)hQvEAc>`{x._CF' );
define( 'NONCE_KEY',         'a,wl%@}:7T},avhZ{aWQ@jC!p Mn!=<NDK#0Sla,%(!Wo[LIF[M[Fr#23K`=Tjz_' );
define( 'AUTH_SALT',         'q8FsnagUg^YSyf*<*STzm5gQc&+j {9qn_}0(Sj/l#0|#kz58NINv2`u:zZir.hQ' );
define( 'SECURE_AUTH_SALT',  '.V(+$E/8,4-w%3=>]hiIIM-OuG0HZ6_Y;xt]s~UN8|co[dW+RnH_-xtq90cw^u(g' );
define( 'LOGGED_IN_SALT',    'wr;7Xk}u?&:vzr8wVouX9hhyRTU-FAvr@mK@+HO#>[B%fRC,pnATdEa_%R9(Mw_4' );
define( 'NONCE_SALT',        '6jHt~`1hUvh9`%dbX`OD9DVPD*:YB})^b7Yx-7F)1;kMEQG|5e=Qws8oUC5&8YRM' );
define( 'WP_CACHE_KEY_SALT', '{VL&W`[e>gbyE7I9.XB)^[8$K0b]C00Ugb=@y4$6-S/J+^?4,:Ihh!7t,WrF52^9' );


/**#@-*/

/**
 * WordPress database table prefix.
 *
 * You can have multiple installations in one database if you give each
 * a unique prefix. Only numbers, letters, and underscores please!
 */
$table_prefix = 'wp_';


/* Add any custom values between this line and the "stop editing" line. */



/**
 * For developers: WordPress debugging mode.
 *
 * Change this to true to enable the display of notices during development.
 * It is strongly recommended that plugin and theme developers use WP_DEBUG
 * in their development environments.
 *
 * For information on other constants that can be used for debugging,
 * visit the documentation.
 *
 * @link https://wordpress.org/support/article/debugging-in-wordpress/
 */
if ( ! defined( 'WP_DEBUG' ) ) {
	define( 'WP_DEBUG', false );
}

define( 'FS_METHOD', 'direct' );
define( 'COOKIEHASH', 'aa2868c21d4ada2f0d5b784ef258fc4c' );
define( 'WP_AUTO_UPDATE_CORE', 'minor' );
/* That's all, stop editing! Happy publishing. */

/** Absolute path to the WordPress directory. */
if ( ! defined( 'ABSPATH' ) ) {
	define( 'ABSPATH', __DIR__ . '/' );
}

/** Sets up WordPress vars and included files. */
require_once ABSPATH . 'wp-settings.php';
