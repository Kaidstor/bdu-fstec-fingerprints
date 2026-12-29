##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "PERCo-Web"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "PERCo-Web access control system web interface."
  website "https://www.perco.ru/"

  matches [
    { :search => "body", :regexp => /<title>\s*PERCo-Web(?:\s*[-–—|][^<]*)?\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/PERCo-Web/i)

    if body.match?(/\/api\/system\/(?:auth|language)\b/i)
      [{ :name => "PERCo-Web API" }]
    else
      []
    end
  end
end
