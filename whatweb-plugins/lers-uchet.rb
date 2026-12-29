##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "LERS-Uchet"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "LERS Uchet resource metering and dispatching web interface."
  website "https://www.lers.ru/"

  matches [
    { :search => "body", :regexp => /<title>[^<]*(?:Веб-интерфейс\s+ЛЭРС|Swagger UI - ЛЭРС)[^<]*<\/title>/i, :certainty => 85 },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/ЛЭРС/i)

    server = @headers["server"].to_s
    has_title = body.match?(/<title>[^<]*ЛЭРС\s+УЧ[ЁЕ]Т[^<]*<\/title>/i)
    return [] unless has_title

    has_app_context =
      body.match?(/\/api\/swagger|x-lers-api-key|<div\b[^<>]{0,500}\bid=["'](?:app|root)["']|Авторизация|Вход/i) ||
      server.match?(/\bKestrel\b/i)

    if has_app_context
      [{ :name => "LERS Uchet web interface", :certainty => 85 }]
    else
      []
    end
  end
end
