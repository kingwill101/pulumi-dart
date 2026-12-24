// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayPrivateLinkConfigurationIpConfiguration({
  /// The name of the IP configuration.
  required final pulumi.Input<String> name,

  /// Is this the Primary IP Configuration?
  required final pulumi.Input<bool> primary,

  /// The Static IP Address which should be used.
  final pulumi.Input<String?>? privateIpAddress,

  /// The allocation method used for the Private IP Address. Possible values are `Dynamic` and `Static`.
  required final pulumi.Input<String> privateIpAddressAllocation,

  /// The ID of the subnet the private link configuration should connect to.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'primary': primary,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddressAllocation': privateIpAddressAllocation,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressAllocation: pulumi.decodeInput(
        map['privateIpAddressAllocation'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
