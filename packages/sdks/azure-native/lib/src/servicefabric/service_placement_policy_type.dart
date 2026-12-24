import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of placement policy for a service fabric service. Following are the possible values.
enum ServicePlacementPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalidDomain("InvalidDomain"),
  valueRequiredDomain("RequiredDomain"),
  valuePreferredPrimaryDomain("PreferredPrimaryDomain"),
  valueRequiredDomainDistribution("RequiredDomainDistribution"),
  valueNonPartiallyPlaceService("NonPartiallyPlaceService");

  static ServicePlacementPolicyType fromValue(String value) => switch (value) {
    "InvalidDomain" => .valueInvalidDomain,
    "RequiredDomain" => .valueRequiredDomain,
    "PreferredPrimaryDomain" => .valuePreferredPrimaryDomain,
    "RequiredDomainDistribution" => .valueRequiredDomainDistribution,
    "NonPartiallyPlaceService" => .valueNonPartiallyPlaceService,
    _ => throw ArgumentError(
      'Unknown ServicePlacementPolicyType value: $value',
    ),
  };
}
