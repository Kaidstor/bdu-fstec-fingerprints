##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Tires2"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Tires and Wheels 2.0 (aspro.tires2) 1C-Bitrix solution."
  website "https://marketplace.1c-bitrix.ru/solutions/aspro.tires2/"

  matches [
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:templates\/aspro[-_]tires2|(?:js|css)\/aspro\.tires2)\//i },
  ]
end
