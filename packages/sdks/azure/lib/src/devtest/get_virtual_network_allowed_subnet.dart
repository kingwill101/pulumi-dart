// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVirtualNetworkAllowedSubnet({
  /// Indicates if this subnet allows public IP addresses. Possible values are `Allow`, `Default` and `Deny`.
  required final pulumi.Input<String> allowPublicIp,

  /// The name of the subnet.
  required final pulumi.Input<String> labSubnetName,

  /// The resource identifier for the subnet.
  required final pulumi.Input<String> resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPublicIp': allowPublicIp,
      'labSubnetName': labSubnetName,
      'resourceId': resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPublicIp: pulumi.decodeInput(
        map['allowPublicIp'],
        pulumi.decodeString,
      ),
      labSubnetName: pulumi.decodeInput(
        map['labSubnetName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
    );
  }
}
