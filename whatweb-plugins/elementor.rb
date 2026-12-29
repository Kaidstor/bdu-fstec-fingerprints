##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Elementor"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Elementor Website Builder plugin for WordPress (excludes Elementor Pro)."
  website "https://elementor.com/"

  matches [
    { :search => "body", :version => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["']Elementor\s+(\d+\.\d+(?:\.\d+)*)\b[^"']*["'])[^<>]{0,500}>/i },
    { :search => "body", :version => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/wp-content\/plugins\/elementor\/assets\/(?:js\/frontend(?:-modules)?|css\/frontend)(?:\.min)?\.(?:js|css)\?[^"']*\bver=(\d+\.\d+(?:\.\d+)*)\b/i },
    { :search => "body", :version => /var\s+elementorFrontendConfig\s*=\s*\{[\s\S]{0,600}?"version"\s*:\s*"(\d+\.\d+(?:\.\d+)*)"/i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/wp-content\/plugins\/elementor\/assets\//i },
  ]
end
