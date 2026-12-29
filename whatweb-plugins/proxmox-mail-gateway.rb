##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Proxmox-Mail-Gateway"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Proxmox Mail Gateway web administration console."
  website "https://www.proxmox.com/en/products/proxmox-mail-gateway"

  # Note: ?ver= on ext6-pmg.css / pmgmanagerlib.js is the pmg-gui package version, not PMG release.
  matches [
    { :search => "body", :regexp => /<title>[^<]*-\s*Proxmox Mail Gateway\s*<\/title>/i },
    { :search => "body", :regexp => /auth_cookie_name\s*:\s*['"]PMGAuthCookie['"]/i },
    { :search => "body", :regexp => /\/pve2\/(?:css\/ext6-pmg\.css|js\/pmgmanagerlib\.js)/i },
  ]
end
