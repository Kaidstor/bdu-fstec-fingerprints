##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Bitrix-JCode-PhotoCompare"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "JCode PhotoCompare (jcode.photocompare / jcode:photo.comparison) 1C-Bitrix module."
  website "https://marketplace.1c-bitrix.ru/solutions/jcode.photocompare/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/jcode(?:\.photocompare|\/photo\.comparison|[._\/][a-z0-9_.-]{0,60}photocompare)/i)

    has_asset = body.match?(
      /<(?:script|link)\b[^<>]{0,500}\b(?:src|href)=["'](?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/(?:bitrix|local)\/(?:(?:js|css|modules)\/jcode\.photocompare|(?:templates\/[^"'<>\/\s]{1,120}\/)?components\/jcode\/photo\.comparison|components\/jcode[._\/][a-z0-9_.-]{0,60}photocompare)\//i
    )
    has_bx_asset = body.match?(
      /\bBX\.(?:setJSList|setCSSList|loadScript)\([^)]{0,1000}["'](?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/(?:bitrix|local)\/(?:(?:js|css|modules)\/jcode\.photocompare|(?:templates\/[^"'<>\/\s]{1,120}\/)?components\/jcode\/photo\.comparison|components\/jcode[._\/][a-z0-9_.-]{0,60}photocompare)\/[^"'<>\s]{0,120}\.(?:js|css)(?:\?[^"'<>]{0,120})?["']/i
    )

    if has_asset || has_bx_asset
      [{ :name => "Bitrix jcode.photocompare" }]
    else
      []
    end
  end
end
