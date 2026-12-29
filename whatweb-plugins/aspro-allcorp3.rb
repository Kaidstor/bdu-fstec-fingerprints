##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp3"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Corporate Website 3.0 (aspro.allcorp3) 1C-Bitrix solution."
  website "https://aspro.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/aspro_allcorp3|(?:js|css)\/aspro\.allcorp3)\//i },
  ]
end
