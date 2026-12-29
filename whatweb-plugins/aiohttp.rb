##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "aiohttp"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "aiohttp asynchronous HTTP server for Python."
  website "https://docs.aiohttp.org/"

  matches [
    { :search => "headers[server]", :version => /^(?:Python\/\d+\.\d+(?:\.\d+)?[ \t]+)?aiohttp\/(\d+\.\d+(?:\.\d+)*)/i },
  ]
end
