// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceNatIpConfiguration({
  /// The name of the private link service.
  required final pulumi.Input<String> name,

  /// Value that indicates if the IP configuration is the primary configuration or not.
  required final pulumi.Input<bool> primary,

  /// The private IP address of the NAT IP configuration.
  required final pulumi.Input<String> privateIpAddress,

  /// The version of the IP Protocol.
  required final pulumi.Input<String> privateIpAddressVersion,

  /// The ID of the subnet to be used by the service.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'primary': primary,
      'privateIpAddress': privateIpAddress,
      'privateIpAddressVersion': privateIpAddressVersion,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddressVersion: pulumi.decodeInput(
        map['privateIpAddressVersion'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
