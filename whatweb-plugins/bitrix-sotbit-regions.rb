##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix-Sotbit-Regions"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Sotbit: Multiregionality (sotbit.regions) 1C-Bitrix module."
  website "https://www.sotbit.ru/"

  matches [
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:bitrix|local)\/(?:(?:js|css)\/sotbit\.regions|components\/sotbit\/regions\.choose)\//i },
  ]
end
