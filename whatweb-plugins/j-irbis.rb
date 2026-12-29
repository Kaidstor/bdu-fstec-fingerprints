##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "J-Irbis"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "J-IRBIS Joomla library web catalog component (ELNIT)."
  website "https://elnit.org/"

  # Note: irbis.xml statically declares <version>1.0.0</version> across releases; never extract version.
  matches [
    { :search => "body", :regexp => /<a\b[^<>]{1,500}href=["'](?!(?:https?:)?\/\/)[^"']*index\.php\?[^"']*\boption=com_irbis\b/i },
    { :search => "body", :regexp => /<(?:script|link)\b[^<>]{1,500}(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/components\/com_irbis\/(?:js\/jirbis(?:_[a-z0-9_]+)?\.js|css\/jirbis(?:_[a-z0-9_]+)?\.css)/i },
    { :search => "body", :regexp => /<(?:script|link)\b[^<>]{1,500}(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/media\/com_jirbis_slider\/(?:js|css)\//i },
  ]
end
