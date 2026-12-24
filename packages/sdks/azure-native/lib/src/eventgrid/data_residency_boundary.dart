import 'package:pulumi/pulumi.dart' as pulumi;

/// Data Residency Boundary of the resource.
enum DataResidencyBoundary(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWithinGeopair("WithinGeopair"),
  valueWithinRegion("WithinRegion");

  static DataResidencyBoundary fromValue(String value) => switch (value) {
    "WithinGeopair" => .valueWithinGeopair,
    "WithinRegion" => .valueWithinRegion,
    _ => throw ArgumentError('Unknown DataResidencyBoundary value: $value'),
  };
}
