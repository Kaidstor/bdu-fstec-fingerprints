##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "OPAC-Global"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "OPAC-Global integrated library web catalog (DIT-M)."
  website "https://opac-global.ru/"

  matches [
    { :search => "headers[location]", :regexp => /\/(?:cgiopac\/)?opacg\/opac\.exe\b/i },
    { :search => "body", :regexp => /<title>[^<]*\bOPAC\s*-\s*Global\b[^<]*<\/title>/i },
    { :search => "body", :regexp => /(?:href|action|src)=["'](?!(?:https?:)?\/\/)[^"']*\/(?:cgiopac\/)?opacg\/opac\.exe\b/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/OPAC\s*-\s*Global/i)

    if body.match?(/(?:ООО|OOO)\s*["«']?ДИТ-М["»']?/i)
      [{ :name => "OPAC-Global DIT-M" }]
    else
      []
    end
  end
end
