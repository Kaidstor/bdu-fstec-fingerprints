##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "FreeScout"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "FreeScout open-source help desk and shared inbox."
  website "https://freescout.net/"

  matches [
    { :search => "body", :regexp => /<html\b[^<>]{0,500}\bdata-fs-mode=["'](?:light|dark|auto)["']/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/FreeScout/i)

    has_title = body.match?(/<title>\s*FreeScout(?:\s*[-–—|][^<]*)?\s*<\/title>/i)
    has_footer = body.match?(/https?:\/\/freescout\.net/i) && body.match?(/Free open source help desk/i)
    has_app_context = body.match?(/\/js\/builds\/vars\.js|freescout\.net/i)

    if has_footer || (has_title && has_app_context)
      [{ :name => "FreeScout" }]
    else
      []
    end
  end
end
