##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Citeck-ECOS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Citeck Community / ECOS ECM and BPM platform."
  website "https://github.com/Citeck/ecos-ui"

  matches [
    { :search => "body", :regexp => /<link\b[^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)\/gateway\/uiserv\/api\/theme\/active\/image\/favicon["']/i },
    { :search => "headers[location]", :regexp => /\/auth\/realms\/ecos\/protocol\/openid-connect\/auth\?[^\r\n]*\bclient_id=ecos-(?:proxy-)?app\b/i, :certainty => 95 },
  ]
end
