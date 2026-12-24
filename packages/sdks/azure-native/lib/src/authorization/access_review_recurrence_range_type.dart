import 'package:pulumi/pulumi.dart' as pulumi;

/// The recurrence range type. The possible values are: endDate, noEnd, numbered.
enum AccessReviewRecurrenceRangeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  endDate("endDate"),
  noEnd("noEnd"),
  numbered("numbered");

  static AccessReviewRecurrenceRangeType fromValue(String value) =>
      switch (value) {
        "endDate" => .endDate,
        "noEnd" => .noEnd,
        "numbered" => .numbered,
        _ => throw ArgumentError(
          'Unknown AccessReviewRecurrenceRangeType value: $value',
        ),
      };
}
