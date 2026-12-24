// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterPrivateLinkConfigurationIpConfiguration({
  /// The name of the IP configuration.
  required final pulumi.Input<String> name,

  /// Indicates whether this IP configuration is primary.
  final pulumi.Input<bool?>? primary,

  /// The private IP address of the IP configuration.
  final pulumi.Input<String?>? privateIpAddress,

  /// The private IP allocation method. Possible values are `Dynamic` and `Static`.
  final pulumi.Input<String?>? privateIpAllocationMethod,

  /// The ID of the Subnet within the Virtual Network where the IP configuration should be provisioned.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'primary': ?primary,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAllocationMethod': ?privateIpAllocationMethod,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAllocationMethod: pulumi.decodeOptionalInput(
        map['privateIpAllocationMethod'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
