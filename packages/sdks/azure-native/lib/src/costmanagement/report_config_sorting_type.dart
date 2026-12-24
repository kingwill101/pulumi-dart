import 'package:pulumi/pulumi.dart' as pulumi;

/// Direction of sort.
enum ReportConfigSortingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAscending("Ascending"),
  valueDescending("Descending");

  static ReportConfigSortingType fromValue(String value) => switch (value) {
    "Ascending" => .valueAscending,
    "Descending" => .valueDescending,
    _ => throw ArgumentError('Unknown ReportConfigSortingType value: $value'),
  };
}
