##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Rukovoditel"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Rukovoditel open-source PHP CRM and project management platform."
  website "https://www.rukovoditel.net/"

  matches [
    { :search => "headers[location]", :regexp => /index\.php\?module=users\/login/i },
    { :search => "body", :version => /Powered by\s+(?:<a\b[^<>]{0,500}>)?Rukovoditel(?:<\/a>)?\s+(?:v\.?\s*)?(\d+\.\d+(?:\.\d+)*)/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/index\.php\?module=users\/login|Powered by\s+(?:<a\b[^<>]{0,500}>)?Rukovoditel\b/i)

    if (m = body.match(/(?:template\/)?(?:css\/default\.css|css\/skins\/[^"'\s>]+|js\/app\.js)\?v=(\d+\.\d+(?:\.\d+)*)/i))
      [{ :version => m[1] }]
    else
      [{ :name => "Rukovoditel" }]
    end
  end
end
