##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "PaloAlto-Expedition"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Palo Alto Networks Expedition configuration migration web tool."
  website "https://live.paloaltonetworks.com/t5/expedition/ct-p/migration_tool"

  passive do
    body = @body.to_s
    return [] unless body.match?(/Expedition Project/i)

    has_title = body.match?(/<title>\s*Expedition Project\s*<\/title>/i)
    has_context = body.match?(/ext-all|Palo Alto|\/libs\/ext|Ext\.application|bootstrap\.js|pan-expedition/i)

    if has_title && has_context
      [{ :name => "Palo Alto Expedition" }]
    else
      []
    end
  end
end
