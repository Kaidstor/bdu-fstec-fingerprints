##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Creatio"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Creatio (formerly Terrasoft / bpm'online) CRM and BPM platform."
  website "https://www.creatio.com/"

  matches [
    { :search => "body", :version => /Terrasoft\.coreVersion\s*=\s*["'](\d+\.\d+(?:\.\d+)*)(?:\s+[^"']{0,64})?["']/i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:creatio\/widget|creatio-sdk\/)|Creatio Debug mode|Terrasoft\.appFramework/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Creatio/i) && !body.match?(/\bBPMSoft\b/i)

    location = @headers["location"].to_s
    cookies = @headers["set-cookie"].to_s
    url = @base_uri.to_s

    has_title = body.match?(/<title>\s*Creatio\s*<\/title>/i)
    has_login_context =
      body.match?(/\/Login\/(?:NuiLogin\.aspx|Login\.html|SSPLogin\.(?:aspx|html))/i) ||
      location.match?(/\/Login\/(?:NuiLogin\.aspx|Login\.html|SSPLogin\.(?:aspx|html))/i) ||
      url.match?(/\/Login\/(?:NuiLogin\.aspx|Login\.html|SSPLogin\.(?:aspx|html))/i) ||
      cookies.match?(/\b(?:BPMLOADER|BPMCSRF)=/i)

    if has_title && has_login_context
      [{ :name => "Creatio login portal" }]
    else
      []
    end
  end
end
