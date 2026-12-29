##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Knomary"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Knomary TMS / HCM — платформа управления обучением и талантами (Knomary CIS / Группа Астра)."
  website "https://knomary.ru/"

  dorks [
    'inurl:"/auth/login" "Платформа управления обучением"',
    '"KnomaryTXP"',
    '"Knomary.com"',
    'inurl:knomary.com/auth/login'
  ]

  matches [

    # Login page branding
    { :search => "body", :name => "Learning Platform Title", :regexp => /<title>\s*Платформа управления обучением\s*<\/title>/i },
    { :search => "body", :name => "Knomary Copyright Meta", :regexp => /<meta\b[^<>]{0,500}name=["']copyright["'][^<>]{0,500}content=["'][^"']*Knomary(?:TXP)?[^"']*["']/i },
    { :search => "body", :name => "Knomary.com Copyright", :regexp => /KnomaryTXP\s*\|\s*Knomary\.com/i },
    { :search => "body", :name => "Talent Management Text", :regexp => /Система управления талантами/i },
    { :search => "body", :name => "Learning Platform Description", :regexp => /Платформа управления обучением даёт возможность получить знания/i },

    # Characteristic paths / assets
    { :search => "body", :name => "auth/login Form", :regexp => /action=["'][^"']*\/auth\/login["']/i },
    { :search => "body", :name => "assets/frontend Path", :regexp => /\/assets\/frontend\/(?:css|js|img)\//i },
    { :search => "body", :name => "brand-colors.css", :regexp => /\/assets\/css\/brand-colors\.css/i },
    { :search => "body", :name => "login.js", :regexp => /\/assets\/frontend\/js\/login\.js/i },
    { :search => "body", :name => "authorization Wrapper", :regexp => /class=["'][^"']*authorization__wrap/i },
    { :search => "body", :name => "authorization Account", :regexp => /js-authorization__account/i },

    # Host / brand mentions
    { :search => "body", :name => "knomary Domain", :regexp => /(?:^|[^\w.-])(?:[\w-]+\.)*knomary(?:\.com|\.ru|\.dev)/i },
    { :search => "body", :name => "devknomarylms", :regexp => /devknomarylms\.ru/i },

    # Cookies (CodeIgniter session commonly used by Knomary TMS)
    { :search => "headers[set-cookie]", :name => "ci_session Cookie", :regexp => /ci_session=/i, :certainty => 25 },
    { :search => "headers[set-cookie]", :name => "csrf_token Cookie", :regexp => /csrf_token=/i, :certainty => 25 },

    # Aggressive probes
    { :url => "/auth/login", :name => "Auth Login Page", :regexp => /Knomary|Платформа управления обучением|authorization__wrap|brand-colors\.css/i },
    { :url => "/assets/css/brand-colors.css", :name => "brand-colors.css File", :regexp => /--|:root|color/i },
  ]

  passive do
    m = []
    body = @body.to_s

    if body =~ /KnomaryTXP/i ||
       body =~ /<title>\s*Платформа управления обучением\s*<\/title>/i ||
       (body =~ /\/assets\/frontend\//i && body =~ /\/auth\/login/i)
      m << { :name => "Knomary Body Fingerprint" }
    end

    if @headers["set-cookie"].to_s =~ /ci_session=/i &&
       body =~ /authorization__wrap|Knomary|Платформа управления обучением/i
      m << { :name => "ci_session + Knomary Body" }
    end

    m
  end
end
