// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the ElasticSAN iSCSI target
class const ElasticSanVolumePropertiesResponse({
  /// iSCSI Target IQN (iSCSI Qualified Name); example: "iqn.2005-03.org.iscsi:server"
  required final pulumi.Input<String> targetIqn,

  /// iSCSI Target Portal Host Name
  required final pulumi.Input<String> targetPortalHostname,

  /// iSCSI Target Portal Port
  required final pulumi.Input<int> targetPortalPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetIqn': targetIqn,
      'targetPortalHostname': targetPortalHostname,
      'targetPortalPort': targetPortalPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
