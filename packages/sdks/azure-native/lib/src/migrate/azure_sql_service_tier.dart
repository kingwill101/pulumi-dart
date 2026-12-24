import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the azure SQL service tier.
enum AzureSqlServiceTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueAutomatic("Automatic"),
  valueGeneralPurpose("GeneralPurpose"),
  valueBusinessCritical("BusinessCritical"),
  valueHyperScale("HyperScale");

  static AzureSqlServiceTier fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Automatic" => .valueAutomatic,
    "GeneralPurpose" => .valueGeneralPurpose,
    "BusinessCritical" => .valueBusinessCritical,
    "HyperScale" => .valueHyperScale,
    _ => throw ArgumentError('Unknown AzureSqlServiceTier value: $value'),
  };
}
