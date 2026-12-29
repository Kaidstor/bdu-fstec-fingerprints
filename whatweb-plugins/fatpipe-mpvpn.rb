##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "FatPipe-MPVPN"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "FatPipe MPVPN SD-WAN/VPN appliance web management interface."
  website "https://www.fatpipeinc.com/"

  passive do
    body = @body.to_s
    location = @headers["location"].to_s
    return [] unless body.match?(/FatPipe\s+MPVPN/i)

    has_strict_title = body.match?(
      /<title>\s{0,20}FatPipe\s{1,8}MPVPN(?:\s|&nbsp;){0,20}(?:\|\s{0,8}Log\s{1,8}in)?\s{0,20}<\/title>/i
    )
    has_fpui_login =
      body.match?(
        /(?:action|href|src)=["'](?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/fpui\/jsp\/login\.jsp(?:\?[^"'<>]{0,120})?["']/i
      ) ||
      body.match?(
        /<meta\b[^<>]{0,500}\bcontent=["'][^"'<>]{0,60}\burl=(?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/fpui\/jsp\/login\.jsp\b/i
      ) ||
      location.match?(/\A(?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/fpui\/jsp\/login\.jsp(?:\?|\z)/i)

    if has_strict_title || has_fpui_login
      [{ :name => "FatPipe MPVPN" }]
    else
      []
    end
  end
end
