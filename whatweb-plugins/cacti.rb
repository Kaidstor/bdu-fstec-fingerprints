##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Cacti"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Cacti network graphing and monitoring web application."
  website "https://www.cacti.net/"

  matches [
    { :search => "body", :version => /<div\s+class=["']versionInfo["']>\s*Version\s+(\d+\.\d+(?:\.\d+)*)\s*\|[^<]{0,120}The Cacti Group/i },
    { :search => "body", :regexp => /<title>\s*Login to Cacti\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    cookies = @headers["set-cookie"].to_s
    return [] unless cookies.match?(/\bCacti=/i) || body.match?(/login_username/i)

    has_cookie_context =
      cookies.match?(/\bCacti=/i) &&
      body.match?(/The Cacti Group|login_username|\/cacti\/|Login to Cacti/i)
    has_form_context =
      body.match?(/\bname=["']login_username["']/i) &&
      body.match?(/The Cacti Group|\/cacti\//i)

    if has_cookie_context || has_form_context
      [{ :name => "Cacti login portal" }]
    else
      []
    end
  end
end
