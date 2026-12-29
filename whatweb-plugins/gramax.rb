##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Gramax"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Gramax self-hosted documentation portal and Markdown editor."
  website "https://gram.ax/"

  matches [
    { :search => "body", :version => /\\?"buildVersion\\?"\s*:\s*\\?"(20\d{2}\.\d+\.\d+-(?:docportal|web)(?:\.\d+)?)\\?"/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.include?("__BASE_PATH__") || body.match?(/Gramax/i)

    is_docportal =
      body.include?("window.__BASE_PATH__") &&
      body.include?("window.initialData") &&
      body.match?(/buildVersion|isCatalogReadOnly/)
    is_web_editor =
      body.match?(/<title>\s*Gramax\s*<\/title>/i) &&
      body.match?(/<script\b[^<>]{0,500}\bsrc=["']\/env\.js["']/i) &&
      body.match?(/\bdata-qa=["']app["']/i)

    if is_docportal || is_web_editor
      [{ :name => "Gramax" }]
    else
      []
    end
  end
end
