// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover({
  /// The ID of the object which will act as an approver.
  required final pulumi.Input<String> objectId,

  /// The type of object acting as an approver. Possible options are `singleUser` and `groupMembers`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'objectId': objectId, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
