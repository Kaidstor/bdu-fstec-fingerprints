##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Max"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Max (aspro.max) 1C-Bitrix e-commerce solution."
  website "https://aspro.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/aspro_max|(?:js|css)\/aspro\.max)\//i },
  ]
end
