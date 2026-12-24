// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP address information for a virtual network adapter reported by the fabric.
class const NicIPAddressSettingsResponse({
  /// Gets the ip address allocation method.
  required final pulumi.Input<String> allocationMethod,

  /// Gets the ip address for the nic.
  required final pulumi.Input<String> ipAddress,

  /// Gets the mask.
  required final pulumi.Input<String> subnetMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationMethod': allocationMethod,
      'ipAddress': ipAddress,
      'subnetMask': subnetMask,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationMethod: pulumi.decodeInput(
        map['allocationMethod'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      subnetMask: pulumi.decodeInput(map['subnetMask'], pulumi.decodeString),
    );
  }
}
