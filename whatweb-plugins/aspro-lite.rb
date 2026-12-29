##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Lite"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Liteshop (aspro.lite) 1C-Bitrix e-commerce solution."
  website "https://aspro.ru/"

  matches [
    { :search => "body", :regexp => /\/(?:bitrix|local)\/(?:templates\/aspro_lite|(?:js|css)\/aspro\.lite)\//i },
  ]
end
