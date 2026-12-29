##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Cisco-ISE"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Cisco Identity Services Engine (ISE) administrative web portal."
  website "https://www.cisco.com/site/us/en/products/security/identity-services-engine/index.html"

  # Note: ?_isever=<digits> is a build timestamp, not an ISE semver release.
  matches [
    { :search => "body", :regexp => /document\.title\s*=\s*['"]Identity Services Engine['"]\s*;/i },
    { :search => "body", :regexp => /<title>\s*Identity Services Engine\s*<\/title>/i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)\/admin\/[^"'\s>]+\?_isever=\d{10,}/i },
  ]

  passive do
    cookies = @headers["set-cookie"].to_s
    return [] unless cookies.match?(/\bAPPSESSIONID=[^;]+;[^\r\n]*\bPath=\/admin\b/i)

    body = @body.to_s
    location = @headers["location"].to_s
    if body.match?(/Identity Services Engine|_isever=|Cisco/i) ||
       location.match?(/^(?!(?:https?:)?\/\/)\/admin\/login\.jsp\b/i)
      [{ :name => "Cisco ISE APPSESSIONID", :certainty => 90 }]
    else
      []
    end
  end
end
