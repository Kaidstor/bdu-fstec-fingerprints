##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Optimus"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Optimus (aspro.optimus) 1C-Bitrix e-commerce solution."
  website "https://aspro.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/aspro_optimus|(?:js|css)\/aspro\.optimus)\//i },
  ]
end
