##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "ManageEngine-EventLog-Analyzer"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Zoho ManageEngine EventLog Analyzer self-hosted SIEM web interface."
  website "https://www.manageengine.com/products/eventlog/"

  matches [
    { :search => "body", :regexp => /<title>\s*ManageEngine\s+EventLog\s+Analyzer\b[^<]{0,80}<\/title>/i },
  ]

  passive do
    body = @body.to_s
    location = @headers["location"].to_s
    url = @base_uri.to_s
    return [] unless body.match?(/EventLog\s+Analyzer/i) || location.match?(/\/event\/index3\.do/i) || url.match?(/\/event\/index3\.do/i)

    has_path =
      location.match?(/^(?!(?:https?:)?\/\/)[^"'\s]*\/event\/index3\.do/i) ||
      url.match?(/\/event\/index3\.do/i) ||
      body.match?(/(?:href|action)=["'](?!(?:https?:)?\/\/)[^"']*\/event\/index3\.do/i)

    if has_path && body.match?(/ManageEngine\s+EventLog\s+Analyzer/i)
      [{ :name => "ManageEngine EventLog Analyzer" }]
    else
      []
    end
  end
end
