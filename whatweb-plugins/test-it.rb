##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Test-IT"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Test IT test management system (TMS)."
  website "https://testit.software/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/PrivateToken|Test\s+IT|testit/i)

    has_api_routes = body.match?(/\/api\/v2\/(?:autoTests|testRuns|ConfigurationParameters)\b/i)
    has_brand_or_auth = body.match?(/PrivateToken|\bTest\s+IT\b|testit/i)

    if (has_api_routes && has_brand_or_auth) ||
       (body.match?(/<title>\s*Test\s+IT\s*<\/title>/i) &&
        body.match?(/PrivateToken|\/api\/v2\/(?:autoTests|testRuns)|testit\.(?:software|tms)/i))
      [{ :name => "Test IT" }]
    else
      []
    end
  end
end
