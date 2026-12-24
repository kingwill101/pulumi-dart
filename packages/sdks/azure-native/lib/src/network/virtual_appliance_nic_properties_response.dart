// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Virtual Appliance NIC properties.
class const VirtualApplianceNicPropertiesResponse({
  /// Instance on which nic is attached.
  required final pulumi.Input<String> instanceName,

  /// NIC name.
  required final pulumi.Input<String> name,

  /// NIC type - PublicNic, PrivateNic, or AdditionalNic.
  required final pulumi.Input<String> nicType,

  /// Private IP address.
  required final pulumi.Input<String> privateIpAddress,

  /// Public IP address.
  required final pulumi.Input<String> publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceName': instanceName,
      'name': name,
      'nicType': nicType,
      'privateIpAddress': privateIpAddress,
      'publicIpAddress': publicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nicType: pulumi.decodeInput(map['nicType'], pulumi.decodeString),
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
