##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "IntraService"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "IntraService service desk web platform (Intravision)."
  website "https://intraservice.ru/"

  matches [
    { :search => "body", :version => /<title>\s*IntraService\s+(\d+\.\d+(?:\.\d+){1,2})\s*<\/title>/i },
    { :search => "body", :regexp => /<title>\s*IntraService\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/JSDefaultDeadline/i)

    if (m = body.match(/<link\b[^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)\/?themes\/css\/default(?:1280)?\.css\?updated=(\d+\.\d+\.\d+(?:\.\d+)?)["']/i))
      [{ :version => m[1] }]
    elsif body.match?(/globalSettings\['JSDefaultDeadline'\]/i) &&
          body.match?(/href=["'](?!(?:https?:)?\/\/)\/Login\/RestorePassword["']/i)
      [{ :name => "IntraService login portal" }]
    else
      []
    end
  end
end
