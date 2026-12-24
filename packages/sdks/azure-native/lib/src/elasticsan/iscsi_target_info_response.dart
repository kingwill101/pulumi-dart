// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Iscsi target information
class const IscsiTargetInfoResponse({
  /// State of the operation on the resource.
  required final pulumi.Input<String> provisioningState,

  /// Operational status of the iSCSI Target.
  final pulumi.Input<String?>? status,

  /// iSCSI Target IQN (iSCSI Qualified Name); example: "iqn.2005-03.org.iscsi:server".
  required final pulumi.Input<String> targetIqn,

  /// iSCSI Target Portal Host Name
  required final pulumi.Input<String> targetPortalHostname,

  /// iSCSI Target Portal Port
  required final pulumi.Input<int> targetPortalPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'status': ?status,
      'targetIqn': targetIqn,
      'targetPortalHostname': targetPortalHostname,
      'targetPortalPort': targetPortalPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      targetIqn: pulumi.decodeInput(map['targetIqn'], pulumi.decodeString),
      targetPortalHostname: pulumi.decodeInput(
        map['targetPortalHostname'],
        pulumi.decodeString,
      ),
      targetPortalPort: pulumi.decodeInput(
        map['targetPortalPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
