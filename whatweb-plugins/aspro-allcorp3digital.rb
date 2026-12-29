##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp3Digital"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Digital 2.0 (aspro.allcorp3digital) 1C-Bitrix solution."
  website "https://marketplace.1c-bitrix.ru/solutions/aspro.allcorp3digital/"

  matches [
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:templates\/aspro[-_]allcorp3digital|(?:js|css)\/aspro\.allcorp3digital)\//i },
  ]
end
