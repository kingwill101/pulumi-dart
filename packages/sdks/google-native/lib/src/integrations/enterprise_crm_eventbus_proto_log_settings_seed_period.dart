import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoLogSettingsSeedPeriod(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  seedPeriodUnspecified("SEED_PERIOD_UNSPECIFIED"),
  day("DAY"),
  week("WEEK"),
  month("MONTH");

  static EnterpriseCrmEventbusProtoLogSettingsSeedPeriod fromValue(
    String value,
  ) => switch (value) {
    "SEED_PERIOD_UNSPECIFIED" => .seedPeriodUnspecified,
    "DAY" => .day,
    "WEEK" => .week,
    "MONTH" => .month,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoLogSettingsSeedPeriod value: $value',
    ),
  };
}
