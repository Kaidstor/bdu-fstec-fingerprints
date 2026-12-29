##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Directum-WebAccess"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "DIRECTUM 5 WebAccess EDMS web client."
  website "https://www.directum.ru/"

  matches [
    { :search => "body", :regexp => /<title>\s*Вход\s*[-–—]\s*Directum\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\bDIRECTUM\b/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s

    has_webaccess =
      body.match?(/DirectumWebAccess|WebAccess\/Logon\.aspx/i) ||
      location.match?(/(?:Directum)?WebAccess\/Logon\.aspx/i) ||
      url.match?(/(?:Directum)?WebAccess\/Logon\.aspx/i)

    if has_webaccess
      [{ :name => "DIRECTUM WebAccess" }]
    else
      []
    end
  end
end
