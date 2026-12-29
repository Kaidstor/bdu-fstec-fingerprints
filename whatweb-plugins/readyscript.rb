##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "ReadyScript"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "ReadyScript Russian PHP e-commerce CMS."
  website "https://readyscript.ru/"

  matches [
    { :search => "body", :regexp => /window\.rsCookieConsentConfig\s*=\s*\{/i },
    { :search => "body", :regexp => /<img\b[^<>]{0,500}\bclass=["']rs-auth-logo["'][^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/resource\/img\/adminstyle\/flatadmin\/auth\/rs-logo\.svg["']/i },
    { :search => "body", :regexp => /window\.global\s*=\s*\{[^}]{0,120}"authUrl"\s*:\s*"\\\/admin\?Act=auth"/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\/cache\/resource\/min_css\//i)

    if body.match?(/<link\b[^<>]{0,500}\bhref=["'](?!(?:https?:)?\/\/)\/cache\/resource\/min_css\/\d+\.css\?t\d+["']/i) &&
       body.match?(/<script\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)\/cache\/resource\/min_js\/\d+\.js\?t\d+["']/i)
      [{ :name => "ReadyScript resource bundle" }]
    else
      []
    end
  end
end
