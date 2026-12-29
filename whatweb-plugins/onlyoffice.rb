##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "ONLYOFFICE"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "ONLYOFFICE Docs / R7-Office Document Server."
  website "https://www.onlyoffice.com/"

  matches [
    { :search => "headers[set-cookie]", :regexp => /\bonlyoffice[-_]cookie=/i },
  ]

  passive do
    body = @body.to_s
    results = []

    modern_welcome = body.match?(/<h1\b[^<>]{0,500}>\s*ONLYOFFICE\s+Docs(?:\s+[^<]{0,64})?\s+installed(?:\s+successfully)?\s*<\/h1>/i)
    title_onlyoffice = body.match?(/<title>[^<]*\bONLYOFFICE\b[^<]*<\/title>/i)
    legacy_welcome = title_onlyoffice && (
      body.match?(/\bid=["']doc-server-header["']/i) ||
      body.match?(/ONLYOFFICE(?:™|&trade;)?\s+Document\s+Server/i) ||
      body.match?(/integrate\s+ONLYOFFICE\s+Docs/i) ||
      body.match?(/\bclass=["'][^"']*\bwelcome2\b/i)
    )
    r7_welcome = body.match?(/(?:Сервер\s+документов\s+(?:«|")?Р7-Офис(?:»|")?|Р7-Офис[\s.]+Сервер\s+документов|R7-Office\s+Document\s+Server)/i) &&
                 body.match?(/(?:установлен|installed|интеграц|\bid=["']doc-server-header["']|\.\.\/example\/|web-apps\/apps\/api\/documents\/api\.js)/i)
    same_origin_api_js = body.match?(/\bsrc\s*=\s*["'](?!(?:https?:)?\/\/)[^"']*\/?web-apps\/apps\/api\/documents\/api\.js(?:[?"'])/i)
    api_version_match = body.match(/\bDocsAPI\.DocEditor\.version\s*=\s*function\s*\(\s*\)\s*\{\s*return\s*["'](\d+\.\d+\.\d+(?:\.\d+)?)["']\s*;?\s*\}/)
    subtitle_version_match =
      if modern_welcome || legacy_welcome
        body.match(/<p\b[^<>]{0,500}\bclass=["'][^"']*\bwelcome2__subtitle\b[^"']*["'][^<>]{0,500}>[^<]*\bVersion\s+(\d+\.\d+\.\d+(?:\.\d+)?)\b/i)
      end

    if api_version_match
      results << { :version => api_version_match[1] }
    elsif subtitle_version_match
      results << { :version => subtitle_version_match[1] }
    elsif modern_welcome || legacy_welcome || r7_welcome || same_origin_api_js
      results << { :name => "ONLYOFFICE Document Server" }
    end

    results
  end
end
