##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Olimpoks"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "OLIMPOKS / OLIMPOKS: Enterprise training and testing web platform (Termika)."
  website "https://olimpoks.ru/"

  matches [
    { :search => "headers[set-cookie]", :regexp => /(?:^|[\s;,])(?:\.OLIMPAUTH|\.OLIMPROLES|WorkplaceToken)=/i },
    { :search => "body", :version => /Номер\s+версии:\s*(\d+\.\d+(?:\.\d+){1,2})\s*(?:<[^>]{1,120}>\s*){0,5}(?:©|&copy;)\s*ООО\s*[«"']ТЕРМИКА[»"']/i },
    { :search => "body", :regexp => /<title>\s*ОЛИМПОКС(?:\s*:\s*Предприятие)?\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/ОЛИМПОКС/i)

    location = @headers["location"].to_s
    has_title = body.match?(/<title>[^<]*ОЛИМПОКС[^<]*<\/title>/i)
    has_context =
      body.match?(/\/Auth\/Admin|\/Olimpoks\/|ТЕРМИКА|action=["'][^"']*\/Auth\//i) ||
      location.match?(/\/Auth\/Admin\b/i)

    if (has_title && has_context) || location.match?(/\/Auth\/Admin\b/i)
      [{ :name => "Olimpoks" }]
    else
      []
    end
  end
end
