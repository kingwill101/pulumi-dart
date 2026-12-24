// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkgroupEndpointVpcEndpointNetworkInterface({
  /// The availability Zone.
  required final pulumi.Input<String> availabilityZone,

  /// The unique identifier of the network interface.
  required final pulumi.Input<String> networkInterfaceId,

  /// The IPv4 address of the network interface within the subnet.
  required final pulumi.Input<String> privateIpAddress,

  /// The unique identifier of the subnet.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': availabilityZone,
      'networkInterfaceId': networkInterfaceId,
      'privateIpAddress': privateIpAddress,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      networkInterfaceId: pulumi.decodeInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
