##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix-Sotbit-Reviews"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Sotbit: Extended Reviews (sotbit.reviews) 1C-Bitrix module."
  website "https://www.sotbit.ru/"

  matches [
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:(?:js|css)\/sotbit\.reviews|components\/sotbit\/(?:rvw|reviews)\.[a-z0-9_.-]+)\//i },
  ]
end
