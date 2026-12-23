// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class FirewallSubnetMapping {
  /// Subnet's IP address type. Valid values: `"DUALSTACK"`, `"IPV4"`.
  final pulumi.Input<String?>? ipAddressType;
  /// Unique identifier for the subnet.
  final pulumi.Input<String> subnetId;

  /// Creates a new [FirewallSubnetMapping].
  /// [ipAddressType] Subnet's IP address type. Valid values: `"DUALSTACK"`, `"IPV4"`.
  /// [subnetId] Unique identifier for the subnet.
  const FirewallSubnetMapping({
    this.ipAddressType,
    required this.subnetId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressType': ?ipAddressType,
      'subnetId': subnetId,
    };
  }

  factory FirewallSubnetMapping.fromMap(Map<String, dynamic> map) {
    return FirewallSubnetMapping(
      ipAddressType: (() { final guardedValue = map['ipAddressType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      subnetId: pulumi.Input.fromValue(map['subnetId'] as String),
    );
  }
}
