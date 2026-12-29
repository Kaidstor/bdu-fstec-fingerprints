##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "NETGEAR-Router-Model"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "NETGEAR Nighthawk / Orbi / DSL router model from WWW-Authenticate realm."
  website "https://www.netgear.com/"

  passive do
    auth = @headers["www-authenticate"].to_s
    return [] unless auth.match?(/NETGEAR|Orbi/i)

    m = auth.match(
      /\ABasic\s+realm=(?:"\s*(NETGEAR|Orbi)\s+([A-Za-z0-9-]+)\s*"|(NETGEAR|Orbi)\s+([A-Za-z0-9-]+))(?:\s*,|\s*\z)/i
    )
    return [] unless m

    prefix = (m[1] || m[3]).to_s.downcase
    raw_model = (m[2] || m[4]).to_s.downcase
    return [] if prefix == "orbi" && !raw_model.start_with?("rb")

    models = {
      "d3600" => "D3600",
      "d6000" => "D6000",
      "d6100" => "D6100",
      "d7800" => "D7800",
      "dc112a" => "DC112A",
      "r6230" => "R6230",
      "r6400" => "R6400",
      "r6700v3" => "R6700v3",
      "r7000" => "R7000",
      "r7500v2" => "R7500v2",
      "r7800" => "R7800",
      "r8000" => "R8000",
      "rbr20" => "RBR20",
      "rbr50" => "RBR50",
      "rbs20" => "RBS20",
      "rbs50" => "RBS50",
      "xr300" => "XR300",
    }

    model = models[raw_model]
    return [] unless model

    [{ :name => "NETGEAR Router WWW-Authenticate", :model => model }]
  end
end
