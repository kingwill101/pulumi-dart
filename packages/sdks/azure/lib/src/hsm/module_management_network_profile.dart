// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ModuleManagementNetworkProfile({
  /// The private IPv4 address of the network interface. Changing this forces a new Dedicated Hardware Security Module to be created.
  required final pulumi.Input<List<String>> networkInterfacePrivateIpAddresses,

  /// The ID of the subnet. Changing this forces a new Dedicated Hardware Security Module to be created.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfacePrivateIpAddresses': networkInterfacePrivateIpAddresses,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfacePrivateIpAddresses: pulumi.decodeInput(
        map['networkInterfacePrivateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
