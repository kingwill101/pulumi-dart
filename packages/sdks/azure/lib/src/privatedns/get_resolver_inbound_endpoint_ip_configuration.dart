// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResolverInboundEndpointIpConfiguration({
  /// The private IP address of the IP configuration.
  required final pulumi.Input<String> privateIpAddress,

  /// The private IP address allocation method.
  required final pulumi.Input<String> privateIpAllocationMethod,

  /// The subnet ID of the IP configuration.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateIpAddress': privateIpAddress,
      'privateIpAllocationMethod': privateIpAllocationMethod,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAllocationMethod: pulumi.decodeInput(
        map['privateIpAllocationMethod'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
