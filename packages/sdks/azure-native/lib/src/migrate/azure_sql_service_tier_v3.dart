import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the azure SQL service tier.
enum AzureSqlServiceTierV3(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlServiceUnknown("SqlService_Unknown"),
  sqlServiceAutomatic("SqlService_Automatic"),
  sqlServiceGeneralPurpose("SqlService_GeneralPurpose"),
  sqlServiceBusinessCritical("SqlService_BusinessCritical"),
  sqlServiceHyperScale("SqlService_HyperScale");

  static AzureSqlServiceTierV3 fromValue(String value) => switch (value) {
    "SqlService_Unknown" => .sqlServiceUnknown,
    "SqlService_Automatic" => .sqlServiceAutomatic,
    "SqlService_GeneralPurpose" => .sqlServiceGeneralPurpose,
    "SqlService_BusinessCritical" => .sqlServiceBusinessCritical,
    "SqlService_HyperScale" => .sqlServiceHyperScale,
    _ => throw ArgumentError('Unknown AzureSqlServiceTierV3 value: $value'),
  };
}
