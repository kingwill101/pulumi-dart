import 'package:pulumi/pulumi.dart' as pulumi;

/// Frequency of the specified amount. Default is CompensationUnit.COMPENSATION_UNIT_UNSPECIFIED.
enum CompensationEntryUnitJobsV4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  compensationUnitUnspecified("COMPENSATION_UNIT_UNSPECIFIED"),
  hourly("HOURLY"),
  daily("DAILY"),
  weekly("WEEKLY"),
  monthly("MONTHLY"),
  yearly("YEARLY"),
  oneTime("ONE_TIME"),
  otherCompensationUnit("OTHER_COMPENSATION_UNIT");

  static CompensationEntryUnitJobsV4 fromValue(String value) => switch (value) {
    "COMPENSATION_UNIT_UNSPECIFIED" => .compensationUnitUnspecified,
    "HOURLY" => .hourly,
    "DAILY" => .daily,
    "WEEKLY" => .weekly,
    "MONTHLY" => .monthly,
    "YEARLY" => .yearly,
    "ONE_TIME" => .oneTime,
    "OTHER_COMPENSATION_UNIT" => .otherCompensationUnit,
    _ => throw ArgumentError(
      'Unknown CompensationEntryUnitJobsV4 value: $value',
    ),
  };
}
