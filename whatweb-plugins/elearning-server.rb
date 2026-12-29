##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "eLearning-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "HyperMethod eLearning Server (4G / 5G) LMS platform."
  website "https://hypermethod.ru/"

  matches [
    { :search => "body", :regexp => /<script\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/hm\/js\/hm\.min\.js(?:\?[^"']*)?["']/i },
    { :search => "body", :regexp => /window\.__HM\.php_config_colors\s*=/i },
    { :search => "body", :regexp => /window\.hm\.core\.Console\b/i },
    { :search => "body", :regexp => /Работает на платформе eLearning Server 5G;\s*разработка компании\s*<a\b[^<>]{0,500}href=["'](?:https?:)?\/\/(?:www\.)?hypermethod\.ru/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/window\.__HM/i)

    if body.match?(/window\.__HM\s*=\s*\{\};[\s\S]{0,400}?window\.__HM\[['"]themeColors['"]\]/i)
      [{ :name => "eLearning Server 5G themeColors" }]
    else
      []
    end
  end
end
