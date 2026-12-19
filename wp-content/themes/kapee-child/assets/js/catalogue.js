/* Enhance the native WooCommerce gallery; never duplicate cart/variation state. */
(function ($) {
  'use strict';
  function enhance() {
    $('.ow-product-gallery .woocommerce-product-gallery').each(function () {
      var gallery = $(this), slider = gallery.data('flexslider'), nativeGallery = gallery.data('product_gallery');
      if (!nativeGallery || gallery.data('owEnhanced')) return;
      gallery.data('owEnhanced', true);
      var tools = gallery.siblings('.ow-gallery-tools');
      var controls = tools.find('.ow-gallery-controls');
      tools.find('.ow-gallery-enlarge').prop('disabled', false).on('click', function (event) {
        nativeGallery.openPhotoswipe(event);
      });
      if (!slider) return;
      controls.find('button').prop('disabled', false);
      var update = function () {
        controls.find('span').text('Image ' + (slider.currentSlide + 1) + ' of ' + slider.count);
        gallery.find('.flex-control-thumbs img').each(function (index) {
          $(this).attr({tabindex: '0', role: 'button', 'aria-label': 'Show product image ' + (index + 1), 'aria-pressed': index === slider.currentSlide ? 'true' : 'false'});
        });
      };
      controls.find('button').first().on('click', function () { gallery.flexslider('prev'); });
      controls.find('button').last().on('click', function () { gallery.flexslider('next'); });
      gallery.on('keydown', '.flex-control-thumbs img', function (event) {
        if (event.key === 'Enter' || event.key === ' ') { event.preventDefault(); $(this).trigger('click'); }
      });
      var previous = slider.vars.after;
      slider.vars.after = function (instance) { if (previous) previous(instance); update(); };
      controls.prop('hidden', slider.count < 2);
      update();
    });
  }
  $(document).on('wc-product-gallery-after-init', enhance);
  $(function () { enhance(); setTimeout(enhance, 600); });
})(jQuery);
