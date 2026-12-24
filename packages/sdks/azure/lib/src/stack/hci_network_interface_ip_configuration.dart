// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciNetworkInterfaceIpConfiguration({
  /// The IPv4 address of the gateway for the Network Interface.
  final pulumi.Input<String?>? gateway,

  /// The prefix length for the address of the Network Interface.
  final pulumi.Input<String?>? prefixLength,

  /// The IPv4 address of the IP configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? privateIpAddress,

  /// The resource ID of the Stack HCI Logical Network bound to the IP configuration. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gateway': ?gateway,
      'prefixLength': ?prefixLength,
      'privateIpAddress': ?privateIpAddress,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      prefixLength: pulumi.decodeOptionalInput(
        map['prefixLength'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
