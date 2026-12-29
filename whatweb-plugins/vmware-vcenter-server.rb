##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "VMware-vCenter-Server"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "VMware vCenter Server virtualization management portal."
  website "https://www.vmware.com/products/cloud-infrastructure/vcenter-server"

  matches [
    { :search => "body", :version => /<name>\s*VMware vCenter Server\s*<\/name>[\s\S]{0,200}?<version>(\d+\.\d+(?:\.\d+)*)<\/version>/i },
    { :search => "body", :regexp => /<name>\s*VMware vCenter Server\s*<\/name>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/vCenter/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s

    has_vcenter_brand = body.match?(/<title>[^<]*\bvCenter\b[^<]*<\/title>|VMware\s+vCenter\s+Server/i)
    has_ui_path =
      body.match?(/["'](?!(?:https?:)?\/\/)[^"']*\/(?:ui|vsphere-client)\/|\/sdk\/vimServiceVersions\.xml/i) ||
      location.match?(/\/(?:ui|vsphere-client)\//i) ||
      url.match?(/\/(?:ui|vsphere-client)\//i)

    if has_vcenter_brand && has_ui_path
      [{ :name => "VMware vCenter Server" }]
    else
      []
    end
  end
end
