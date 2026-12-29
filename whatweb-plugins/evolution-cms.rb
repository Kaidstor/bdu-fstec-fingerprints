##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Evolution-CMS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Evolution CMS open-source PHP content management system."
  website "https://evo.im/"

  matches [
    { :search => "body", :regexp => /<title>[^<]{0,200}\(Evolution CMS Manager Login\)<\/title>/i },
    { :search => "body", :regexp => /href=["']https?:\/\/evo\.im\/?["'][^<>]{0,500}>Evolution CMS<\/a>[\s\S]{0,120}licensed under the GPL/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/mx_loginbox/i)

    if body.match?(/id=["']mx_loginbox["'][\s\S]{0,2500}(?:src=["'](?!(?:https?:)?\/\/)[^"']*media\/style\/[^"'\s>]+\/images\/misc\/login-logo\.png["']|Evolution CMS)/i)
      [{ :name => "Evolution CMS login box" }]
    else
      []
    end
  end
end
