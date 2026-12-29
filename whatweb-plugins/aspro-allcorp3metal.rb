##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp3Metal"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Metal (aspro.allcorp3metal) 1C-Bitrix solution."
  website "https://marketplace.1c-bitrix.ru/solutions/aspro.allcorp3metal/"

  matches [
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:templates\/aspro[-_]allcorp3metal|(?:js|css)\/aspro\.allcorp3metal)\//i },
  ]
end
