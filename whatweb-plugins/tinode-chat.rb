##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Tinode-Chat"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Tinode open-source self-hosted instant messaging web client."
  website "https://github.com/tinode/chat"

  matches [
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']application-name["'])(?=[^<>]{0,500}\bcontent=["']Tinode Web["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']description["'])(?=[^<>]{0,500}\bcontent=["']Tinode instant messenger in a browser["'])[^<>]{0,500}>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/Tinode/i)

    if body.match?(/<title>\s*Tinode\s*<\/title>/i) &&
       body.match?(/og:title["'][^<>]{0,500}content=["']Tinode Web["']|\/v0\/channels\b/i)
      [{ :name => "Tinode Web" }]
    else
      []
    end
  end
end
