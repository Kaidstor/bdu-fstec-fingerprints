##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "ManageEngine-ServiceDesk-Plus"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Zoho ManageEngine ServiceDesk Plus ITSM web portal (excludes ServiceDesk Plus MSP)."
  website "https://www.manageengine.com/products/service-desk/"

  # Note: 5-digit build number in /scripts/Login.js?<build> is NOT a semver version; do not emit :version from it.
  passive do
    body = @body.to_s
    cookies = @headers["set-cookie"].to_s
    return [] unless cookies.match?(/\b(?:SDPSESSIONID|sdpcsrfcookie)=/i) || body.match?(/ManageEngine\s+ServiceDesk\s+Plus/i)
    return [] if body.match?(/ServiceDesk\s+Plus\s*(?:-\s*)?MSP\b/i)

    if cookies.match?(/\b(?:SDPSESSIONID|sdpcsrfcookie)=/i) ||
       body.match?(/<title>[^<]*ManageEngine\s+ServiceDesk\s+Plus[^<]*<\/title>/i) ||
       (body.match?(/ManageEngine\s+ServiceDesk\s+Plus/i) &&
        body.match?(/src=["'](?!(?:https?:)?\/\/)\/scripts\/Login\.js\?\d{4,6}["']/i))
      [{ :name => "ManageEngine ServiceDesk Plus" }]
    else
      []
    end
  end
end
