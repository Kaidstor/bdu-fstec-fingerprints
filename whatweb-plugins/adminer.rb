##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Adminer"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Adminer single-file PHP database management web interface."
  website "https://www.adminer.org/"

  matches [
    { :search => "headers[set-cookie]", :regexp => /\badminer_(?:sid|key)=/i },
    { :search => "body", :version => /href=["']https?:\/\/(?:www\.)?adminer\.org\/?["'][^<>]{0,120}>(?:<img\b[^<>]{0,160}>)?Adminer<\/a>\s*<span\s+class=["']version["']>(\d+\.\d+(?:\.\d+)*)/i },
    { :search => "body", :version => /partial\(\s*verifyVersion\s*,\s*['"](\d+\.\d+(?:\.\d+)*)['"]/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Adminer/i)

    if body.match?(/<title>[^<]{0,80}\s-\sAdminer<\/title>/i) && body.match?(/name=["']auth\[driver\]["']/i)
      [{ :name => "Adminer login form" }]
    else
      []
    end
  end
end
