##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "BPMSoft"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "BPMSoft low-code CRM/BPM platform."
  website "https://bpmsoft.ru/"

  matches [
    { :search => "body", :version => /BPMSoft\.coreVersion\s*=\s*["'](\d+\.\d+(?:\.\d+)*)(?:\s+[^"']{0,64})?["']/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\bBPMSoft\b/i)

    location = @headers["location"].to_s
    cookies = @headers["set-cookie"].to_s
    url = @base_uri.to_s

    has_login_context =
      body.match?(/\/Login\/(?:NuiLogin\.aspx|Login\.html|SSPLogin\.(?:aspx|html))|BPMSoft\.WebHost/i) ||
      location.match?(/\/Login\/(?:NuiLogin\.aspx|Login\.html|SSPLogin\.(?:aspx|html))/i) ||
      url.match?(/\/Login\/(?:NuiLogin\.aspx|Login\.html|SSPLogin\.(?:aspx|html))/i) ||
      cookies.match?(/\b(?:BPMLOADER|BPMCSRF)=/i)

    if has_login_context
      [{ :name => "BPMSoft login portal" }]
    else
      []
    end
  end
end
