##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp3Medc"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Medical Center 3.0 (aspro.allcorp3medc) 1C-Bitrix solution."
  website "https://marketplace.1c-bitrix.ru/solutions/aspro.allcorp3medc/"

  matches [
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:templates\/aspro[-_]allcorp3medc|(?:js|css)\/aspro\.allcorp3medc)\//i },
  ]
end
