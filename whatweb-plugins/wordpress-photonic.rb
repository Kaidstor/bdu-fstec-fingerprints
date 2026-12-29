##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "WordPress-Photonic"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Photonic Gallery & Lightbox plugin for WordPress (Aquoid)."
  website "https://aquoid.com/plugins/photonic/"

  # Note: ?ver= on photonic.css/js is a filemtime timestamp (Ymd-Gis), NOT plugin semver; never extract it.
  matches [
    { :search => "body", :regexp => /(?:href|src)=["'](?!(?:https?:)?\/\/)[^"'\s>]*\/wp-content\/plugins\/photonic\/include\/(?:css\/front-end\/core\/photonic|js\/front-end\/)/i },
    { :search => "body", :regexp => /<link\b(?=[^<>]{0,500}\bid=["']photonic-css["'])(?=[^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)[^"'\s>]*\/wp-content\/plugins\/photonic\/)[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<script\b(?=[^<>]{0,500}\bid=["']photonic-js["'])(?=[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)[^"'\s>]*\/wp-content\/plugins\/photonic\/)[^<>]{0,500}>/i },
  ]
end
