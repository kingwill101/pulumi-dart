// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration of preserved resources.
class const StatefulPolicyPreservedStateResponseComputeBeta({
  /// Disks created on the instances that will be preserved on instance delete, update, etc. This map is keyed with the device names of the disks.
  required final pulumi.Input<Map<String, String>> disks,

  /// External network IPs assigned to the instances that will be preserved on instance delete, update, etc. This map is keyed with the network interface name.
  required final pulumi.Input<Map<String, String>> externalIPs,

  /// Internal network IPs assigned to the instances that will be preserved on instance delete, update, etc. This map is keyed with the network interface name.
  required final pulumi.Input<Map<String, String>> internalIPs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks': disks,
      'externalIPs': externalIPs,
      'internalIPs': internalIPs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      externalIPs: pulumi.decodeInput(
        map['externalIPs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      internalIPs: pulumi.decodeInput(
        map['internalIPs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
