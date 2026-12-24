// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// IP address and subnet mask.
class const HostIPAddressInformationResponse({
  /// IP address
  required final pulumi.Input<String> ipAddress,

  /// Subnet mask
  required final pulumi.Input<String> subnetMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ipAddress, 'subnetMask': subnetMask};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      subnetMask: pulumi.decodeInput(map['subnetMask'], pulumi.decodeString),
    );
  }
}
