##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "WebTorgiKS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Keysystems Web-Torgi KS / KS-Torgi procurement portal."
  website "https://www.keysystems.ru/"

  matches [
    { :search => "body", :version => /(?:КС[-\s]Торги|WEB[-\s]Торги[-\s]КС)(?:\.\s*Версия|\s+Версия)?\s+(\d+\.\d+\.\d+\.\d+)/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Торги/i)

    has_title = body.match?(/<title>[^<]*(?:КС[-\s]Торги|WEB[-\s]Торги[-\s]КС)[^<]*<\/title>/i)
    return [] unless has_title

    if body.match?(/Кейсистемс|Регистрация в системе|LoginView|PlatformHandler\.axd|\/webtorgi\/|:::\s*КС-Торги/i)
      [{ :name => "Web-Torgi KS" }]
    else
      []
    end
  end
end
