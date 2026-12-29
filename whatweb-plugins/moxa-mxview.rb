##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Moxa-MXview"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Moxa MXview industrial network management software web interface."
  website "https://www.moxa.com/en/products/industrial-network-infrastructure/network-management-software/mxview-series"

  matches [
    { :search => "body", :regexp => /<title>\s*(?:Moxa\s+)?MXview\s*<\/title>/i },
  ]
end
