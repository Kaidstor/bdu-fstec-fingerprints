##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Arfa-CMS"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Arfa-CMS Russian PHP content management system."
  website "https://arfa-cms.ru/"

  matches [
    { :search => "body", :regexp => /#arfacms-overlay\{|#arfacms-loading\{/i },
    { :search => "body", :regexp => /Разработано на\s+(?:<a\b[^<>]{0,500}>)?Арфа-CMS/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/logo404/i)

    if body.match?(/<div\s+id=["']logo["']\s+class=["']logo404["'][^<>]{0,500}document\.getElementById\('loginForm'\)/i) &&
       body.match?(/Критическая ошибка: Модуль не установлен =>/i)
      [{ :name => "Arfa-CMS 404 page" }]
    else
      []
    end
  end
end
