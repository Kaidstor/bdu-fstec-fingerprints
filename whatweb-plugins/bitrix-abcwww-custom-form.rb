##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix-Abcwww-CustomForm"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Abcwww Custom Feedback Form (abcwww:custom.form) 1C-Bitrix module."
  website "https://marketplace.1c-bitrix.ru/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/abcwww\/custom\.form|jsCustomForm/i)

    has_asset = body.match?(
      /<(?:script|link)\b[^<>]{0,500}\b(?:src|href)=["'](?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/(?:bitrix|local)\/(?:components\/abcwww\/custom\.form\/|templates\/[^"'<>\/\s]{1,120}\/components\/abcwww\/custom\.form\/)/i
    )
    has_form =
      body.match?(/\bjsCustomResult\b/) &&
      body.match?(
        /<form\b[^<>]{0,500}\bclass=["'][^"'<>]{0,200}\bjsCustomForm\b[^"'<>]{0,200}["'][^<>]{0,500}>[\s\S]{0,4000}\bjsCustomResult\b/
      )

    if has_asset || has_form
      [{ :name => "Bitrix abcwww:custom.form" }]
    else
      []
    end
  end
end
