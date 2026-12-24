import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the export. Note that 'Usage' is equivalent to 'ActualCost' and is applicable to exports that do not yet provide data for charges or amortization for service reservations.
enum ExportType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUsage("Usage"),
  valueActualCost("ActualCost"),
  valueAmortizedCost("AmortizedCost");

  static ExportType fromValue(String value) => switch (value) {
    "Usage" => .valueUsage,
    "ActualCost" => .valueActualCost,
    "AmortizedCost" => .valueAmortizedCost,
    _ => throw ArgumentError('Unknown ExportType value: $value'),
  };
}
