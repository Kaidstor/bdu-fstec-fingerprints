##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Aspro-Allcorp3Stroy"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Aspro: Construction 2.0 (aspro.allcorp3stroy) 1C-Bitrix solution."
  website "https://marketplace.1c-bitrix.ru/solutions/aspro.allcorp3stroy/"

  matches [
    { :search => "body", :regexp => /(?:href|src|action)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:templates\/aspro[-_]allcorp3stroy|(?:js|css)\/aspro\.allcorp3stroy)\//i },
  ]
end
