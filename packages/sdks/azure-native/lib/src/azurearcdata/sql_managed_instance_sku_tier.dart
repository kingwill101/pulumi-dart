import 'package:pulumi/pulumi.dart' as pulumi;

/// The pricing tier for the instance.
enum SqlManagedInstanceSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeneralPurpose("GeneralPurpose"),
  valueBusinessCritical("BusinessCritical");

  static SqlManagedInstanceSkuTier fromValue(String value) => switch (value) {
    "GeneralPurpose" => .valueGeneralPurpose,
    "BusinessCritical" => .valueBusinessCritical,
    _ => throw ArgumentError('Unknown SqlManagedInstanceSkuTier value: $value'),
  };
}
