##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Webasyst"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Webasyst PHP web application framework."
  website "https://www.webasyst.com/"

  matches [
    { :search => "body", :version => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/wa-content\/(?:js\/jquery-wa|css\/wa)\/[^"'\s>]+\?v=(\d+\.\d+(?:\.\d+)*)/i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/wa-content\/(?:js|css)\//i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/wa-data\/public\//i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["'][^"']*\bWebasyst\b[^"']*["'])[^<>]{0,500}>/i },
  ]
end
