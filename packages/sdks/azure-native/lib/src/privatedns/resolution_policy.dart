import 'package:pulumi/pulumi.dart' as pulumi;

/// The resolution policy on the virtual network link. Only applicable for virtual network links to privatelink zones, and for A,AAAA,CNAME queries. When set to 'NxDomainRedirect', Azure DNS resolver falls back to public resolution if private dns query resolution results in non-existent domain response.
enum ResolutionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  nxDomainRedirect("NxDomainRedirect");

  static ResolutionPolicy fromValue(String value) => switch (value) {
    "Default" => .default_,
    "NxDomainRedirect" => .nxDomainRedirect,
    _ => throw ArgumentError('Unknown ResolutionPolicy value: $value'),
  };
}
