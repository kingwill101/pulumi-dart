import 'package:pulumi/pulumi.dart' as pulumi;

/// Period Type.
enum GoogleCloudChannelV1PeriodPeriodType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  periodTypeUnspecified("PERIOD_TYPE_UNSPECIFIED"),
  day("DAY"),
  month("MONTH"),
  year("YEAR");

  static GoogleCloudChannelV1PeriodPeriodType fromValue(String value) =>
      switch (value) {
        "PERIOD_TYPE_UNSPECIFIED" => .periodTypeUnspecified,
        "DAY" => .day,
        "MONTH" => .month,
        "YEAR" => .year,
        _ => throw ArgumentError(
          'Unknown GoogleCloudChannelV1PeriodPeriodType value: $value',
        ),
      };
}
