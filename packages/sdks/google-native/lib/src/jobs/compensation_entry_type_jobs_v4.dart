import 'package:pulumi/pulumi.dart' as pulumi;

/// Compensation type. Default is CompensationType.COMPENSATION_TYPE_UNSPECIFIED.
enum CompensationEntryTypeJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  compensationTypeUnspecified("COMPENSATION_TYPE_UNSPECIFIED"),
  base("BASE"),
  bonus("BONUS"),
  signingBonus("SIGNING_BONUS"),
  equity("EQUITY"),
  profitSharing("PROFIT_SHARING"),
  commissions("COMMISSIONS"),
  tips("TIPS"),
  otherCompensationType("OTHER_COMPENSATION_TYPE");

  static CompensationEntryTypeJobsV4 fromValue(String value) => switch (value) {
    "COMPENSATION_TYPE_UNSPECIFIED" => .compensationTypeUnspecified,
    "BASE" => .base,
    "BONUS" => .bonus,
    "SIGNING_BONUS" => .signingBonus,
    "EQUITY" => .equity,
    "PROFIT_SHARING" => .profitSharing,
    "COMMISSIONS" => .commissions,
    "TIPS" => .tips,
    "OTHER_COMPENSATION_TYPE" => .otherCompensationType,
    _ => throw ArgumentError(
      'Unknown CompensationEntryTypeJobsV4 value: $value',
    ),
  };
}
