##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "AVReg"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "AVReg Linux video surveillance web interface and avregd HTTP server."
  website "https://avreg.net/"

  matches [
    { :search => "headers[server]", :version => /^avregd\/(\d+\.\d+[a-z0-9._-]*)/i },
    { :search => "headers[server]", :regexp => /^avregd$/i, :certainty => 75 },
    { :search => "body", :regexp => /\/avreg-cgi\/(?:jpg\/image|mjpg\/video)\.cgi/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\/avreg\//i)

    if body.match?(/\bAVReg\b|\/avreg-cgi\//i)
      [{ :name => "AVReg web interface" }]
    else
      []
    end
  end
end
