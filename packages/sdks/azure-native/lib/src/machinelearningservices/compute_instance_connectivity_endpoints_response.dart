// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines all connectivity endpoints and properties for an ComputeInstance.
class const ComputeInstanceConnectivityEndpointsResponse({
  /// Private IP Address of this ComputeInstance (local to the VNET in which the compute instance is deployed).
  required final pulumi.Input<String> privateIpAddress,

  /// Public IP Address of this ComputeInstance.
  required final pulumi.Input<String> publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIpAddress': privateIpAddress,
      'publicIpAddress': publicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
