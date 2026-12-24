import 'package:pulumi/pulumi.dart' as pulumi;

enum RouterNatSubnetworkToNatSourceIpRangesToNatItemComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  allIpRanges("ALL_IP_RANGES"),
  listOfSecondaryIpRanges("LIST_OF_SECONDARY_IP_RANGES"),
  primaryIpRange("PRIMARY_IP_RANGE");

  static RouterNatSubnetworkToNatSourceIpRangesToNatItemComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "ALL_IP_RANGES" => .allIpRanges,
    "LIST_OF_SECONDARY_IP_RANGES" => .listOfSecondaryIpRanges,
    "PRIMARY_IP_RANGE" => .primaryIpRange,
    _ => throw ArgumentError(
      'Unknown RouterNatSubnetworkToNatSourceIpRangesToNatItemComputeBeta value: $value',
    ),
  };
}
