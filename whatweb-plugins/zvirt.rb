##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "zVirt"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Orion soft zVirt virtualization management platform (oVirt-based)."
  website "https://orionsoft.ru/zvirt"

  # Require BOTH /ovirt-engine/ and zVirt branding to avoid false positives on upstream oVirt/RHV/OLVM.
  passive do
    body = @body.to_s
    return [] unless body.match?(/\bzVirt\b/i)

    location = @headers["location"].to_s
    url = @base_uri.to_s

    has_ovirt_path =
      body.match?(/\/ovirt-engine\//i) ||
      location.match?(/\/ovirt-engine\//i) ||
      url.match?(/\/ovirt-engine\//i)

    if has_ovirt_path
      [{ :name => "zVirt Manager" }]
    else
      []
    end
  end
end
