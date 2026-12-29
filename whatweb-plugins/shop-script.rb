##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Shop-Script"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Shop-Script e-commerce CMS on Webasyst framework."
  website "https://www.shop-script.ru/"

  matches [
    { :search => "body", :version => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/wa-apps\/shop\/(?:js|css)\/[^"'\s>]+\?v=(\d+\.\d+(?:\.\d+)*)/i },
    { :search => "body", :regexp => /(?:src|href)=["'](?!(?:https?:)?\/\/)[^"']*\/wa-(?:apps|data\/public)\/shop\//i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["'][^"']*\bShop-Script\b[^"']*["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /Powered by\s+(?:<a\b[^<>]{0,500}>)?\s*Shop-Script\b/i },
  ]

  passive do
    cookies = @headers["set-cookie"].to_s
    return [] unless cookies.match?(/\bshop_cart=/i)

    if @body.to_s.match?(/\/wa-(?:content|apps|data)\//i)
      [{ :name => "Shop-Script cookie + Webasyst" }]
    else
      []
    end
  end
end
