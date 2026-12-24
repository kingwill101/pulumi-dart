// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of SubnetMapping
class const SubnetMapping({
  /// [Network Load Balancers] The allocation ID of the Elastic IP address for an internet-facing load balancer.
  final pulumi.Input<String?>? allocationId,

  /// [Network Load Balancers] The IPv6 address.
  final pulumi.Input<String?>? iPv6Address,

  /// A IPAddressType
  final pulumi.Input<String?>? ipAddressType,

  /// [Network Load Balancers] The private IPv4 address for an internal load balancer.
  final pulumi.Input<String?>? privateIPv4Address,

  /// A SubnetId.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'iPv6Address': ?iPv6Address,
      'ipAddressType': ?ipAddressType,
      'privateIPv4Address': ?privateIPv4Address,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      iPv6Address: pulumi.decodeOptionalInput(
        map['iPv6Address'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      privateIPv4Address: pulumi.decodeOptionalInput(
        map['privateIPv4Address'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
