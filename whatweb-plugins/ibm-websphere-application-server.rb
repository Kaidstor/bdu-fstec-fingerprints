##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "IBM-WebSphere-Application-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "IBM WebSphere Application Server."
  website "https://www.ibm.com/products/websphere-application-server"

  matches [
    { :search => "headers[server]", :version => /^WebSphere Application Server\/(\d+\.\d+(?:\.\d+)*)/i },
    { :search => "headers[server]", :regexp => /^WebSphere Application Server$/i, :certainty => 90 },
  ]

  passive do
    cookies = @headers["set-cookie"].to_s
    return [] unless cookies.match?(/\bLtpaToken2?=/i)

    body = @body.to_s
    if body.match?(/WebSphere Application Server|\/ibm\/console\//i)
      [{ :name => "IBM WebSphere Application Server", :certainty => 85 }]
    else
      []
    end
  end
end
