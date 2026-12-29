##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Idea-Platform"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Idea Platform Service Manager web portal."
  website "https://ideaplatform.ru/"

  matches [
    { :search => "body", :regexp => /window\.ipSaasConfig\?\.FaviconImage/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/maintenance-image/i)

    if body.match?(/<link\b[^<>]{0,500}\brel=["']maintenance-image["'][^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)\/img\/server_under_maintenance\.svg["'][\s\S]{0,400}<link\b[^<>]{0,500}\brel=["']apple-touch-icon["'][^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)\/img\/logo-ip-192\.png["']/i)
      [{ :name => "Idea Platform" }]
    else
      []
    end
  end
end
