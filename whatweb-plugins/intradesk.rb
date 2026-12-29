##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "IntraDesk"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "IntraDesk Service Desk / Help Desk web platform (Intravision)."
  website "https://intradesk.ru/"

  matches [
    { :search => "body", :regexp => /id=["']intra-index-html-root-portal-container["']/i },
    { :search => "body", :regexp => /id=["']intra-error-load-script-modules["']/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/app-portals-root/i)

    if body.match?(/<app-portals-root>[\s\S]{0,1500}?function\s+intraReload\s*\(/i)
      [{ :name => "IntraDesk portal", :certainty => 95 }]
    else
      []
    end
  end
end
