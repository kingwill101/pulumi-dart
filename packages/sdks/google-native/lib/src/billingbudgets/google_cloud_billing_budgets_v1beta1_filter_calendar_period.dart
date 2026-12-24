import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies to track usage for recurring calendar period. For example, assume that CalendarPeriod.QUARTER is set. The budget will track usage from April 1 to June 30, when the current calendar month is April, May, June. After that, it will track usage from July 1 to September 30 when the current calendar month is July, August, September, so on.
enum GoogleCloudBillingBudgetsV1beta1FilterCalendarPeriod(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  calendarPeriodUnspecified("CALENDAR_PERIOD_UNSPECIFIED"),
  month("MONTH"),
  quarter("QUARTER"),
  year("YEAR");

  static GoogleCloudBillingBudgetsV1beta1FilterCalendarPeriod fromValue(
    String value,
  ) => switch (value) {
    "CALENDAR_PERIOD_UNSPECIFIED" => .calendarPeriodUnspecified,
    "MONTH" => .month,
    "QUARTER" => .quarter,
    "YEAR" => .year,
    _ => throw ArgumentError(
      'Unknown GoogleCloudBillingBudgetsV1beta1FilterCalendarPeriod value: $value',
    ),
  };
}
