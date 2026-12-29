##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp2"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Corporate Website 2.0 (aspro.allcorp2) 1C-Bitrix solution."
  website "https://aspro.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/aspro_allcorp2|(?:js|css)\/aspro\.allcorp2)\//i },
  ]
end
