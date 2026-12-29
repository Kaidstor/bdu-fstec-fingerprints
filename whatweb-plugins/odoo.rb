##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Odoo"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.2"
  description "Odoo ERP and web application platform (Community and Enterprise)."
  website "https://www.odoo.com/"

  matches [
    { :search => "body", :version => /"server_version"\s*:\s*"(\d+\.\d+(?:\.\d+)?)(?:\+e)?"[\s\S]{0,200}?"server_version_info"/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bname=["']generator["'])(?=[^<>]{0,500}\bcontent=["']Odoo["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<script\b[^<>]{0,500}\bid=["']web\.layout\.odooscript["'][^<>]{0,500}>/i },
    { :search => "body", :regexp => /\bodoo\.__session_info__\s*=\s*\{/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/\/web\/login/i)

    if body.match?(/<form\b[^<>]{0,500}\baction=["'](?!(?:https?:)?\/\/)[^"']*\/web\/login["'][^<>]{0,500}>[\s\S]{0,1500}?(?:Powered by\s*<span>Odoo<\/span>|web\.layout\.odooscript|oe_login_form)/i)
      [{ :name => "Odoo login form" }]
    else
      []
    end
  end
end
