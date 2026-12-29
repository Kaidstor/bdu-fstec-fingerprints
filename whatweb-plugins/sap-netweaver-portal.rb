##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "SAP-NetWeaver-Portal"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "SAP NetWeaver Enterprise Portal (AS Java)."
  website "https://www.sap.com/"

  passive do
    body = @body.to_s
    location = @headers["location"].to_s
    url = @base_uri.to_s

    has_portal_path =
      location.match?(/\/irj\/(?:portal|go\/km\/docs\/)/i) ||
      url.match?(/\/irj\/(?:portal|go\/km\/docs\/)/i) ||
      body.match?(/\/irj\/(?:portal|go\/km\/docs\/)|\/webdynpro\/resources\/sap\.com\//i)
    return [] unless has_portal_path

    server = @headers["server"].to_s
    cookies = @headers["set-cookie"].to_s
    has_sap_context =
      server.match?(/SAP NetWeaver Application Server/i) ||
      !@headers["sap-server"].to_s.empty? ||
      cookies.match?(/\b(?:MYSAPSSO2|saplb_[^=]*)=/i) ||
      body.match?(/SAP NetWeaver Portal|j_security_check/i)

    if has_sap_context
      [{ :name => "SAP NetWeaver Portal" }]
    else
      []
    end
  end
end
