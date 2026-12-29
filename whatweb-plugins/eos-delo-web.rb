##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "EOS-Delo-Web"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "EOS EDMS DELO / DELO-Web client."
  website "https://eos.ru/eos_products/eos_delo/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/ДЕЛО-WEB/i)

    location = @headers["location"].to_s
    cookies = @headers["set-cookie"].to_s
    url = @base_uri.to_s

    has_title = body.match?(/<title>[^<]*ДЕЛО-WEB[^<]*<\/title>/i)
    has_eos = body.match?(/Электронные\s+Офисные\s+Системы|\beos\.ru\b/i)
    has_aspnet =
      body.match?(/Login\.aspx|\/DeloWeb\/|Вход в систему/i) ||
      location.match?(/Login\.aspx|\/DeloWeb\//i) ||
      url.match?(/Login\.aspx|\/DeloWeb\//i) ||
      cookies.match?(/\bASP\.NET_SessionId=/i)

    if (has_title && (has_aspnet || has_eos)) || (has_eos && has_aspnet)
      [{ :name => "EOS Delo-Web" }]
    else
      []
    end
  end
end
