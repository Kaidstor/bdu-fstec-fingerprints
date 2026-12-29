##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Next"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Next (aspro.next) 1C-Bitrix e-commerce solution."
  website "https://aspro.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/aspro_next|(?:js|css)\/aspro\.next)\//i },
  ]
end
