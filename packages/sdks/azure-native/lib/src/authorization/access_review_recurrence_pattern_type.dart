import 'package:pulumi/pulumi.dart' as pulumi;

/// The recurrence type : weekly, monthly, etc.
enum AccessReviewRecurrencePatternType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  weekly("weekly"),
  absoluteMonthly("absoluteMonthly");

  static AccessReviewRecurrencePatternType fromValue(String value) =>
      switch (value) {
        "weekly" => .weekly,
        "absoluteMonthly" => .absoluteMonthly,
        _ => throw ArgumentError(
          'Unknown AccessReviewRecurrencePatternType value: $value',
        ),
      };
}
