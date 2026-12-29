##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Fortinet-FortiAnalyzer"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Fortinet FortiAnalyzer web management console."
  website "https://www.fortinet.com/products/management/fortianalyzer"

  passive do
    body = @body.to_s
    return [] unless body.match?(/FortiAnalyzer/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s

    in_login_path =
      body.match?(/\/p\/login\//i) ||
      location.match?(/\/p\/login\//i) ||
      url.match?(/\/p\/login\//i)
    has_title = body.match?(/<title>[^<]*\bFortiAnalyzer\b[^<]*<\/title>/i)
    has_platform_span = body.match?(/<span\b[^<>]{0,500}\bclass=["'][^"']*\bplatform\b[^"']*["'][^<>]{0,500}>\s*FAZ-/i)

    if (has_title && (in_login_path || has_platform_span)) ||
       (in_login_path && body.match?(/\bFortiAnalyzer\b/i))
      [{ :name => "FortiAnalyzer console" }]
    else
      []
    end
  end
end
