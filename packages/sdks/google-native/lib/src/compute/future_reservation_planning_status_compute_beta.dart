import 'package:pulumi/pulumi.dart' as pulumi;

/// Planning state before being submitted for evaluation
enum FutureReservationPlanningStatusComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  draft("DRAFT"),
  planningStatusUnspecified("PLANNING_STATUS_UNSPECIFIED"),
  submitted("SUBMITTED");

  static FutureReservationPlanningStatusComputeBeta fromValue(String value) =>
      switch (value) {
        "DRAFT" => .draft,
        "PLANNING_STATUS_UNSPECIFIED" => .planningStatusUnspecified,
        "SUBMITTED" => .submitted,
        _ => throw ArgumentError(
          'Unknown FutureReservationPlanningStatusComputeBeta value: $value',
        ),
      };
}
