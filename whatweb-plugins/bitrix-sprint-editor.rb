##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix-Sprint-Editor"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Sprint Editor (sprint.editor) content manager block editor for 1C-Bitrix."
  website "https://github.com/andreyryabin/sprint.editor"

  passive do
    body = @body.to_s
    return [] unless body.match?(/sprint\.editor\/(?:blocks|assets)/i)

    has_asset = body.match?(
      /<(?:script|link)\b[^<>]{0,500}\b(?:src|href)=["'](?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/(?:bitrix|local)\/(?:(?:templates\/[^"'<>\/\s]{1,120}\/)?components\/sprint\.editor\/blocks|admin\/sprint\.editor\/assets)\//i
    )
    has_quoted_asset = body.match?(
      /["'](?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/(?:bitrix|local)\/(?:(?:templates\/[^"'<>\/\s]{1,120}\/)?components\/sprint\.editor\/blocks\/(?:templates\/)?[^"'<>\/\s]{1,120}\/_(?:style\.css|grid\.css|script\.js)|admin\/sprint\.editor\/assets\/fancybox3\/jquery\.fancybox\.min\.(?:css|js))/i
    )

    if has_asset || has_quoted_asset
      [{ :name => "Bitrix sprint.editor" }]
    else
      []
    end
  end
end
