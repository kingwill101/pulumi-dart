import 'package:pulumi/pulumi.dart' as pulumi;

/// A calendar period, semantically "since the start of the current ". At this time, only DAY, WEEK, FORTNIGHT, and MONTH are supported.
enum ServiceLevelObjectiveCalendarPeriod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  calendarPeriodUnspecified("CALENDAR_PERIOD_UNSPECIFIED"),
  day("DAY"),
  week("WEEK"),
  fortnight("FORTNIGHT"),
  month("MONTH"),
  quarter("QUARTER"),
  half("HALF"),
  year("YEAR");

  static ServiceLevelObjectiveCalendarPeriod fromValue(String value) =>
      switch (value) {
        "CALENDAR_PERIOD_UNSPECIFIED" => .calendarPeriodUnspecified,
        "DAY" => .day,
        "WEEK" => .week,
        "FORTNIGHT" => .fortnight,
        "MONTH" => .month,
        "QUARTER" => .quarter,
        "HALF" => .half,
        "YEAR" => .year,
        _ => throw ArgumentError(
          'Unknown ServiceLevelObjectiveCalendarPeriod value: $value',
        ),
      };
}
