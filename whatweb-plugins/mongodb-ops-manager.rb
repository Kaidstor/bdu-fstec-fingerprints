##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "MongoDB-Ops-Manager"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "MongoDB Ops Manager web administration console."
  website "https://www.mongodb.com/products/ops-manager"

  matches [
    { :search => "body", :regexp => /<title>\s*MongoDB Ops Manager\s*<\/title>/i },
  ]
end
