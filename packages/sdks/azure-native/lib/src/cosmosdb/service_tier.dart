import 'package:pulumi/pulumi.dart' as pulumi;

/// Service Tier for the fleetspace. GeneralPurpose types refers to single write region accounts that can be added to this fleetspace, whereas BusinessCritical refers to multi write region.
enum ServiceTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeneralPurpose("GeneralPurpose"),
  valueBusinessCritical("BusinessCritical");

  static ServiceTier fromValue(String value) => switch (value) {
    "GeneralPurpose" => .valueGeneralPurpose,
    "BusinessCritical" => .valueBusinessCritical,
    _ => throw ArgumentError('Unknown ServiceTier value: $value'),
  };
}
