##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Svod-SMART"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Keysystems Svod-SMART budget reporting ASP.NET web client."
  website "https://www.keysystems.ru/"

  matches [
    { :search => "body", :version => /СВОД-СМАРТ,?\s+ВЕРСИЯ\s+(\d+\.\d+(?:\.\d+)+)/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Свод-СМАРТ/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s
    has_web_context =
      body.match?(/Авторизация в комплексе|LoginView\.aspx|PlatformHandler\.axd|svod_smart_web/i) ||
      location.match?(/svod_smart_web|LoginView\.aspx/i) ||
      url.match?(/svod_smart_web|LoginView\.aspx/i)

    if has_web_context
      [{ :name => "Svod-SMART web client" }]
    else
      []
    end
  end
end
