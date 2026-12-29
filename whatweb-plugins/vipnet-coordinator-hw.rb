##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "ViPNet-Coordinator-HW"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "InfoTeCS ViPNet Coordinator HW VPN gateway web management interface."
  website "https://infotecs.ru/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/ViPNet/i)

    has_model = body.match?(/ViPNet\s+Coordinator\s+HW\d*/i)
    return [] unless has_model

    has_webui = body.match?(/Infotecs\.\s*SGA\.|Administrator\s+login|Type\s+your\s+user\s+password:|Войти\s+как\s+администратор/i)
    has_title_and_vendor =
      body.match?(/<title>[^<]*ViPNet\s+Coordinator\s+HW\d*[^<]*<\/title>/i) &&
      body.match?(/\bInfotecs\b/i)

    if has_webui || has_title_and_vendor
      [{ :name => "ViPNet Coordinator HW WebUI" }]
    else
      []
    end
  end
end
