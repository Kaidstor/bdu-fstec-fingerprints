##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Zyxel-ZLD"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Zyxel ZLD (ZyWALL / USG / NXC / UAG) administrative web interface."
  website "https://www.zyxel.com/"

  passive do
    body = @body.to_s
    return [] unless body.match?(/zld_product_spec\.js|zyFunction\.js|zyxel_style1|2FA-access\.cgi/i)

    has_zld_script = body.match?(
      /<script\b[^<>]{0,500}\bsrc=["'](?!(?:https?:)?\/\/)(?:[^"'<>\s]{0,200}\/)?ext-js\/app\/common\/(?:zld_product_spec|zyFunction)\.js(?:\?[^"'<>]{0,120})?["']/i
    )
    has_zld_body_class = body.match?(
      /<body\b[^<>]{0,500}\bclass=["'][^"'<>]{0,200}\bzyxel\s+zyxel_style1\b/i
    )
    has_zld_style = body.match?(/\bzyxel\s+zyxel_style1\b/i)
    has_2fa_cgi = body.match?(
      /(?:action|href|src)=["'](?!(?:https?:)?\/\/)[^"'<>\s]{0,200}\/2FA-access\.cgi(?:\?[^"'<>]{0,120})?["']/i
    )

    models = {
      "NXC2500" => "NXC2500",
      "NXC5500" => "NXC5500",
      "UAG2100" => "UAG2100",
      "UAG4100" => "UAG4100",
      "USG110" => "USG110",
      "USG1100" => "USG1100",
      "USG1900" => "USG1900",
      "USG20-VPN" => "USG20-VPN",
      "USG20W-VPN" => "USG20W-VPN",
      "USG210" => "USG210",
      "USG2200" => "USG2200",
      "USG2200-VPN" => "USG2200-VPN",
      "USG310" => "USG310",
      "USG40" => "USG40",
      "USG40W" => "USG40W",
      "USG60" => "USG60",
      "USG60W" => "USG60W",
    }

    model = nil
    if (m = body.match(/<title>\s{0,32}(?:ZyWALL\s{1,8})?([A-Za-z0-9][A-Za-z0-9 -]{2,22}[A-Za-z0-9])\s{0,32}<\/title>/i))
      normalized = m[1].strip.sub(/\AUSG\s+(?=\d)/i, "USG").upcase
      model = models[normalized]
    end

    matched =
      has_zld_script ||
      has_zld_body_class ||
      (has_zld_style && (has_2fa_cgi || !model.nil? || body.match?(/weblogin\.cgi|zyxel_logo/i))) ||
      (has_2fa_cgi && (!model.nil? || body.match?(/\bzyxel\b/i)))

    return [] unless matched

    entry = { :name => "Zyxel ZLD Web Interface" }
    entry[:model] = model if model
    [entry]
  end
end
