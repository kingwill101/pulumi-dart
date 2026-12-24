// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVolumeGroupNetworkRule({
  /// The action to take when an access attempt to this Elastic SAN Volume Group from this Subnet is made.
  required final pulumi.Input<String> action,

  /// The ID of the Subnet from which access to this Elastic SAN Volume Group is allowed.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
