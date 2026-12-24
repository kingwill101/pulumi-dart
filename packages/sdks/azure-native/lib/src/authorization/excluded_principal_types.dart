import 'package:pulumi/pulumi.dart' as pulumi;

enum ExcludedPrincipalTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  servicePrincipalsAsTarget("ServicePrincipalsAsTarget"),
  servicePrincipalsAsRequestor("ServicePrincipalsAsRequestor");

  static ExcludedPrincipalTypes fromValue(String value) => switch (value) {
    "ServicePrincipalsAsTarget" => .servicePrincipalsAsTarget,
    "ServicePrincipalsAsRequestor" => .servicePrincipalsAsRequestor,
    _ => throw ArgumentError('Unknown ExcludedPrincipalTypes value: $value'),
  };
}
