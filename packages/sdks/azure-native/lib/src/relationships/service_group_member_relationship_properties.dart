// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceGroupMember relationship properties.
class const ServiceGroupMemberRelationshipProperties({
  /// The relationship target resource id.
  required final pulumi.Input<String> targetId,

  /// The relationship target tenant id.
  final pulumi.Input<String?>? targetTenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetId': targetId,
      'targetTenant': ?targetTenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetId: pulumi.decodeInput(map['targetId'], pulumi.decodeString),
      targetTenant: pulumi.decodeOptionalInput(
        map['targetTenant'],
        pulumi.decodeString,
      ),
    );
  }
}
