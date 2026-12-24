import 'package:pulumi/pulumi.dart' as pulumi;

/// Report type.
enum ReportTypeMigrationcenterV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  totalCostOfOwnership("TOTAL_COST_OF_OWNERSHIP");

  static ReportTypeMigrationcenterV1alpha1 fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "TOTAL_COST_OF_OWNERSHIP" => .totalCostOfOwnership,
        _ => throw ArgumentError(
          'Unknown ReportTypeMigrationcenterV1alpha1 value: $value',
        ),
      };
}
