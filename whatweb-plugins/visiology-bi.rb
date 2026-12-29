##
# Source: https://github.com/Kaidstor/bdu-fstec-fingerprints
# License: MIT
##
Plugin.define do
  name "Visiology-BI"
  authors ["bdu-fstec-fingerprints contributors"]
  version "0.1"
  description "Visiology BI analytics platform web portal."
  website "https://visiology.su/"

  # Note: /viqube/version branch only exposes minor branch (e.g. 2.41 without patch); presence-only to avoid FP on patched 2.41.1+.
  matches [
    { :search => "body", :regexp => /<title>\s*Visiology\s+Аналитическая\s+система\s*<\/title>/i },
  ]

  passive do
    body = @body.to_s
    return [] unless body.match?(/configurationHolder|VisApp/i)

    has_angular_config =
      body.match?(/<html\b[^<>]{0,500}\bng-app=["']VisApp["'][^<>]{0,500}>/i) &&
      body.match?(/window\.configurationHolder\s*=\s*\{/i)
    has_core_config =
      body.match?(/configurationHolder\s*=\s*\{[^}]{0,600}"identityServerClientId"\s*:\s*"DashboardsApp"[^}]{0,600}"coreLogicRelativeUri"\s*:\s*"\/corelogic"/i) ||
      body.match?(/configurationHolder\s*=\s*\{[^}]{0,600}"viqubeRelativeUri"\s*:\s*"\/viqube"[^}]{0,600}"viqubeAdminRelativeUri"\s*:\s*"\/vqadmin"/i)

    if has_angular_config || has_core_config
      [{ :name => "Visiology BI" }]
    else
      []
    end
  end
end
