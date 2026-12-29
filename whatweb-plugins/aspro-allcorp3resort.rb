##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp3Resort"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Resort 2.0 (aspro.allcorp3resort) 1C-Bitrix solution."
  website "https://marketplace.1c-bitrix.ru/solutions/aspro.allcorp3resort/"

  matches [
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:templates\/aspro[-_]allcorp3resort|(?:js|css)\/aspro\.allcorp3resort)\//i },
  ]
end
