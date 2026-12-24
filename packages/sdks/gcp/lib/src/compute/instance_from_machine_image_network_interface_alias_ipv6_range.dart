// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceFromMachineImageNetworkInterfaceAliasIpv6Range({
  /// The IPv6 CIDR range represented by this alias IP range.
  required final pulumi.Input<String> ipCidrRange,

  /// The subnetwork secondary range name specifying the secondary range from which to allocate the IP CIDR range for this alias IP range.
  final pulumi.Input<String?>? subnetworkRangeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipCidrRange': ipCidrRange,
      'subnetworkRangeName': ?subnetworkRangeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipCidrRange: pulumi.decodeInput(map['ipCidrRange'], pulumi.decodeString),
      subnetworkRangeName: pulumi.decodeOptionalInput(
        map['subnetworkRangeName'],
        pulumi.decodeString,
      ),
    );
  }
}
