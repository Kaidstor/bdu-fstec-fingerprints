##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Corporate Website (aspro.allcorp) 1C-Bitrix solution."
  website "https://aspro.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/aspro_allcorp|(?:js|css)\/aspro\.allcorp)\//i },
  ]
end
