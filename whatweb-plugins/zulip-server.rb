##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Zulip-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Zulip open-source team chat server."
  website "https://zulip.com/"

  matches [
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bproperty=["']og:site_name["'])(?=[^<>]{0,500}\bcontent=["']Zulip["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<meta\b(?=[^<>]{0,500}\bproperty=["']og:image["'])(?=[^<>]{0,500}\bcontent=["'][^"']*\/images\/logo\/zulip-icon-128x128\.png["'])[^<>]{0,500}>/i },
    { :search => "body", :regexp => /<h1\s+class=["']get-started["']>\s*Log in to Zulip\s*<\/h1>/i },
    { :search => "body", :regexp => /<i\s+class=["']zulip-icon\s+zulip-icon-/i },
  ]
end
