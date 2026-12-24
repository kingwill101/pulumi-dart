import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of peering set for this internal range.
enum InternalRangePeeringNetworkconnectivityV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  peeringUnspecified("PEERING_UNSPECIFIED"),
  forSelf("FOR_SELF"),
  forPeer("FOR_PEER"),
  notShared("NOT_SHARED");

  static InternalRangePeeringNetworkconnectivityV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "PEERING_UNSPECIFIED" => .peeringUnspecified,
    "FOR_SELF" => .forSelf,
    "FOR_PEER" => .forPeer,
    "NOT_SHARED" => .notShared,
    _ => throw ArgumentError(
      'Unknown InternalRangePeeringNetworkconnectivityV1alpha1 value: $value',
    ),
  };
}
