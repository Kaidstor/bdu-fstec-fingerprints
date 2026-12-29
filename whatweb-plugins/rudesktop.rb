##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "RuDesktop"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "RuDesktop remote desktop and device management login portal."
  website "https://rudesktop.ru/"

  passive do
    body = @body.to_s
    if body.match?(/<title>[^<]*\bRuDesktop\b[^<]*<\/title>/i) &&
       body.match?(/<(?:span|div)\b[^<>]{0,500}\bclass=["'][^"']*\brd-login__logo-text\b[^"']*["'][^<>]{0,500}>\s*RuDesktop\s*</i)
      [{ :name => "RuDesktop login portal" }]
    else
      []
    end
  end
end
