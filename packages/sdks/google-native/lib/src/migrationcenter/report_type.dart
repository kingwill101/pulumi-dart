import 'package:pulumi/pulumi.dart' as pulumi;

/// Report type.
enum ReportType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  totalCostOfOwnership("TOTAL_COST_OF_OWNERSHIP");

  static ReportType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TOTAL_COST_OF_OWNERSHIP" => .totalCostOfOwnership,
    _ => throw ArgumentError('Unknown ReportType value: $value'),
  };
}
