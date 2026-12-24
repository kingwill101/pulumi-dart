// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouterNatSubnetwork({
  /// Self-link of the subnetwork resource that will use NAT64
  required final pulumi.Input<String> name,

  /// List of the secondary ranges of the subnetwork that are allowed
  /// to use NAT. This can be populated only if
  /// `LIST_OF_SECONDARY_IP_RANGES` is one of the values in
  /// sourceIpRangesToNat
  ///
  /// &lt;a name="nestedNat64Subnetwork"&gt;&lt;/a&gt;The `nat64Subnetwork` block supports:
  final pulumi.Input<List<String>?>? secondaryIpRangeNames,

  /// List of options for which source IPs in the subnetwork
  /// should have NAT enabled. Supported values include:
  /// `ALL_IP_RANGES`, `LIST_OF_SECONDARY_IP_RANGES`,
  /// `PRIMARY_IP_RANGE`.
  required final pulumi.Input<List<String>> sourceIpRangesToNats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'secondaryIpRangeNames': ?secondaryIpRangeNames,
      'sourceIpRangesToNats': sourceIpRangesToNats,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secondaryIpRangeNames: pulumi.decodeOptionalInput(
        map['secondaryIpRangeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceIpRangesToNats: pulumi.decodeInput(
        map['sourceIpRangesToNats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
