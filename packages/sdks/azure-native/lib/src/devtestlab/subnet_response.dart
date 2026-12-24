// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Subnet information.
class const SubnetResponse({
  /// The permission policy of the subnet for allowing public IP addresses (i.e. Allow, Deny)).
  final pulumi.Input<String?>? allowPublicIp,

  /// The name of the subnet as seen in the lab.
  final pulumi.Input<String?>? labSubnetName,

  /// The resource ID of the subnet.
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPublicIp': ?allowPublicIp,
      'labSubnetName': ?labSubnetName,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPublicIp: pulumi.decodeOptionalInput(
        map['allowPublicIp'],
        pulumi.decodeString,
      ),
      labSubnetName: pulumi.decodeOptionalInput(
        map['labSubnetName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
