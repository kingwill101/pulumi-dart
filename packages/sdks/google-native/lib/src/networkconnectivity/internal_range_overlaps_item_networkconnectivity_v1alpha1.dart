import 'package:pulumi/pulumi.dart' as pulumi;

enum InternalRangeOverlapsItemNetworkconnectivityV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  overlapUnspecified("OVERLAP_UNSPECIFIED"),
  overlapRouteRange("OVERLAP_ROUTE_RANGE"),
  overlapExistingSubnetRange("OVERLAP_EXISTING_SUBNET_RANGE");

  static InternalRangeOverlapsItemNetworkconnectivityV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "OVERLAP_UNSPECIFIED" => .overlapUnspecified,
    "OVERLAP_ROUTE_RANGE" => .overlapRouteRange,
    "OVERLAP_EXISTING_SUBNET_RANGE" => .overlapExistingSubnetRange,
    _ => throw ArgumentError(
      'Unknown InternalRangeOverlapsItemNetworkconnectivityV1alpha1 value: $value',
    ),
  };
}
