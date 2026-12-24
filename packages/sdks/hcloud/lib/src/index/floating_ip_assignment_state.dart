// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FloatingIpAssignment resources.
class const FloatingIpAssignmentState({
  /// ID of the Floating IP.
  final pulumi.Input<int?>? floatingIpId,

  /// ID of the Server the Floating IP is assigned to.
  final pulumi.Input<int?>? serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'floatingIpId': ?floatingIpId,
      'serverId': ?serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      floatingIpId: pulumi.decodeOptionalInput(
        map['floatingIpId'],
        pulumi.decodeInt,
      ),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
    );
  }
}
