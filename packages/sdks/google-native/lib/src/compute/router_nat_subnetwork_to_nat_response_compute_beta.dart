// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the IP ranges that want to use NAT for a subnetwork.
class const RouterNatSubnetworkToNatResponseComputeBeta({
  /// URL for the subnetwork resource that will use NAT.
  required final pulumi.Input<String> name,

  /// A list of the secondary ranges of the Subnetwork that are allowed to use NAT. This can be populated only if "LIST_OF_SECONDARY_IP_RANGES" is one of the values in source_ip_ranges_to_nat.
  required final pulumi.Input<List<String>> secondaryIpRangeNames,

  /// Specify the options for NAT ranges in the Subnetwork. All options of a single value are valid except NAT_IP_RANGE_OPTION_UNSPECIFIED. The only valid option with multiple values is: ["PRIMARY_IP_RANGE", "LIST_OF_SECONDARY_IP_RANGES"] Default: [ALL_IP_RANGES]
  required final pulumi.Input<List<String>> sourceIpRangesToNat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secondaryIpRangeNames': secondaryIpRangeNames,
      'sourceIpRangesToNat': sourceIpRangesToNat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secondaryIpRangeNames: pulumi.decodeInput(
        map['secondaryIpRangeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceIpRangesToNat: pulumi.decodeInput(
        map['sourceIpRangesToNat'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
