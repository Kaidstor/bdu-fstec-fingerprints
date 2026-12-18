##
# WhatWeb plugin for WebSoft HCM (formerly WebTutor)
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "WebSoft"
  authors [
    "bdu-fstec-fingerprints contributors",
  ]
  version "0.3"
  description "WebSoft HCM (formerly WebTutor) — российская платформа управления талантами / LMS / HCM (реестр ПО №10623)."
  website "https://www.websoft.ru/"

  dorks [
    'inurl:"view_doc.html"',
    'inurl:"custom_web_template.html"',
    'inurl:"/_wt/"',
    '"scripts/wt-common.js"'
  ]

  matches [
    # Core JS / CSS
    { :search => "body", :name => "wt-common.js", :regexp => /scripts\/wt-common\.js/i },
    { :search => "body", :name => "wt_tools_web.js", :regexp => /scripts\/wt_tools_web\.js/i },
    { :search => "body", :name => "wt-lp.js", :regexp => /scripts\/wt-lp\.js/i },
    { :search => "body", :name => "wt-fonts.css", :regexp => /wt-fonts\.css/i },
    { :search => "body", :name => "style_lpe.css", :regexp => /style_lpe\.css/i },

    # Typical WebSoft HTML endpoints
    { :search => "body", :name => "custom_web_template.html", :regexp => /custom_web_template\.html\?custom_web_template_id=/i },
    { :search => "body", :name => "download_file.html", :regexp => /download_file\.html\?file_id=/i },
    { :search => "body", :name => "view_doc.html", :regexp => /view_doc\.html\?/i },
    { :search => "body", :name => "lpapi.html", :regexp => /lpapi\.html/i },

    # URL path prefixes
    { :search => "body", :name => "_wt Path", :regexp => /\/_wt\//i },
    { :search => "body", :name => "_custom_web Path", :regexp => /\/_custom_web\//i },

    # DOM markers
    { :search => "body", :name => "wt-body", :regexp => /id=["']wt-body["']/i },
    { :search => "body", :name => "wt-lp Classes", :regexp => /class=["'][^"']*wt-lp-/i },
    { :search => "body", :name => "wt-init-vars", :regexp => /class=["'][^"']*wt-init-vars/i },

    # Branding / titles
    { :search => "body", :name => "WebSoft Title", :regexp => /<title>[^<]*WebSoft[^<]*<\/title>/i },
    { :search => "body", :name => "WebSoft Meta Description", :regexp => /<meta[^>]+content=["'][^"']*WebSoft(?:\s+HCM)?[^"']*["']/i },
    { :search => "body", :name => "WebTutor Text", :regexp => /\bWebTutor\b/i },

    # Explicit version extraction (passive headers, meta, script query strings, JS config)
    { :search => "headers[x-websoft-version]", :name => "X-WebSoft-Version Header", :version => /\b(20\d{2}\.\d+(?:\.\d+)*)\b/i },
    { :search => "headers[x-webtutor-version]", :name => "X-WebTutor-Version Header", :version => /\b(20\d{2}\.\d+(?:\.\d+)*)\b/i },
    { :search => "headers[server]", :name => "WebSoft Server Version", :version => /(?:WebSoft(?:\s+HCM)?|WebTutor)[\/\s]+(20\d{2}\.\d+(?:\.\d+)*)/i },
    { :search => "body", :name => "WebSoft Body Version", :version => /(?:WebSoft\s+HCM|WebTutor)\s+(?:v\.?\s*)?(20\d{2}\.\d+(?:\.\d+)*)/i },
    { :search => "body", :name => "WebSoft Script Query Version", :version => /scripts\/(?:wt-common|wt_tools_web|wt-lp)\.js\?(?:[^"'\s>]*&)?(?:v|ver|version|build)=(20\d{2}\.\d+(?:\.\d+)*)/i },
    { :search => "body", :name => "WebSoft Config Version", :version => /["'](?:websoft|wt|spxml)_version["']\s*[:=]\s*["'](20\d{2}\.\d+(?:\.\d+)*)["']/i },

    # Course player assets
    { :search => "body", :name => "Ext5 Player CSS", :regexp => /pp\/Ext5\/player\.css/i },

    # Aggressive URL probes (-a 3 / -a 4)
    { :url => "/scripts/wt-common.js", :name => "wt-common.js File", :regexp => /wt-container|_wt_menu|wt-menu/i },
    { :url => "/scripts/wt_tools_web.js", :name => "wt_tools_web.js File", :regexp => /window\.tools_web|get_mode_clean_url/i },
    { :url => "/pp/Ext5/player.css", :name => "Ext5 Player CSS File", :regexp => /wt-calendar/i },
    { :url => "/view_doc.html", :name => "view_doc.html", :regexp => /wt-common|custom_web_template|wt-body|WebSoft/i },
    { :url => "/_wt/default", :name => "_wt/default", :regexp => /wt-common|custom_web_template|wt-body|WebSoft/i },
  ]

  passive do
    m = []
    body = @body.to_s

    if body =~ /scripts\/wt-common\.js/i ||
       body =~ /custom_web_template\.html/i ||
       body =~ /id=["']wt-body["']/i ||
       body =~ /\/_wt\//i
      m << { :name => "WebSoft Body Fingerprint" }
    end

    if @headers["set-cookie"].to_s =~ /SessionID=/i &&
       (body =~ /wt-common|custom_web_template|wt-body|view_doc\.html/i)
      m << { :name => "SessionID + WebSoft Body" }
    end

    m
  end
end
