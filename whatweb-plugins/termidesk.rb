##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Termidesk"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Termidesk VDI connection broker web portal (Uveon / Astra Group)."
  website "https://termidesk.ru/"

  matches [
    { :search => "body", :version => /\/api\/auth\/v(\d+\.\d+)\/authenticators\b/i },
    { :search => "body", :regexp => /"authUuid"\s*:\s*"[0-9a-f-]{36}"[\s\S]{0,200}?"authSmallName"/i },
    { :search => "body", :regexp => /<title>\s*(?:Termidesk|Термидеск)\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Termidesk|Термидеск|authSmallName|\/api\/webui\//i)

    if (m = body.match(/\/api\/auth\/v(\d+\.\d+)\/(?:legacy\/login|login)\b/i))
      [{ :version => m[1] }]
    elsif body.match?(/<title>[^<]*(?:Termidesk|Термидеск)[^<]*<\/title>/i) &&
          body.match?(/\/api\/webui\/|\/api\/auth\/v\d+\.\d+\/|\/api\/docs\/|authSmallName/i)
      [{ :name => "Termidesk VDI" }]
    else
      []
    end
  end
end
