// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceNetworkInterfaceAliasIpRange({
  /// The IP CIDR range represented by this alias IP range. This IP CIDR range
  /// must belong to the specified subnetwork and cannot contain IP addresses reserved by
  /// system or used by other network interfaces. This range may be a single IP address
  /// (e.g. 10.2.3.4), a netmask (e.g. /24) or a CIDR format string (e.g. 10.1.2.0/24).
  required final pulumi.Input<String> ipCidrRange,

  /// The subnetwork secondary range name specifying
  /// the secondary range from which to allocate the IP CIDR range for this alias IP
  /// range. If left unspecified, the primary range of the subnetwork will be used.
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
