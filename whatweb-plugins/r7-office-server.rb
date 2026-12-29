##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "R7-Office-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "R7-Office Corporate Server (workspace portal)."
  website "https://r7-office.ru/"

  matches [
    { :search => "body", :regexp => /"ldapEnabled"\s*:\s*(?:true|false)[\s\S]{0,400}?"providers"\s*:\s*\[[^\]]*"gosuslugi"/i, :certainty => 90 },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Р7-Офис|r7-office/i)

    location = @headers["location"].to_s
    cookies = @headers["set-cookie"].to_s
    url = @base_uri.to_s

    has_portal_marker =
      body.match?(/\/Auth\.aspx|\/products\/files\//i) ||
      location.match?(/\/Auth\.aspx|\/products\/files\//i) ||
      url.match?(/\/Auth\.aspx|\/products\/files\//i) ||
      cookies.match?(/\basc_auth_key=/i)

    if has_portal_marker
      [{ :name => "R7-Office Portal", :certainty => 75 }]
    else
      []
    end
  end
end
