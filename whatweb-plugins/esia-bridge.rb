##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "ESIA-Bridge"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Identity Blitz ESIA-Bridge authentication gateway (Reak Soft)."
  website "https://www.identityblitz.ru/"

  matches [
    { :search => "headers[set-cookie]", :regexp => /(?:^|[\s;,])tokenSCS=/i, :certainty => 95 },
    { :search => "headers[location]", :regexp => /^(?!(?:https?:)?\/\/)\/blitz\/bridge\/(?:dp\/)?entrance(?:\?|$)/i, :certainty => 95 },
    { :search => "body", :regexp => /(?:href|action)=["'](?!(?:https?:)?\/\/)\/blitz\/bridge\/(?:dp\/)?entrance(?:\?|["'])/i, :certainty => 85 },
  ]
end
