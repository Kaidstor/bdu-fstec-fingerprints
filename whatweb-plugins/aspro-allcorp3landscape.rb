##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp3Landscape"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Landscape 2.0 (aspro.allcorp3landscape) 1C-Bitrix solution."
  website "https://marketplace.1c-bitrix.ru/solutions/aspro.allcorp3landscape/"

  matches [
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:templates\/aspro[-_]allcorp3landscape|(?:js|css)\/aspro\.allcorp3landscape)\//i },
  ]
end
