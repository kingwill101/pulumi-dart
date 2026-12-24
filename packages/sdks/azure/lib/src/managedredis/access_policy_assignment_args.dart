// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedredis_access_policy_assignment_access_policy_assignment_args_doc}
/// The set of arguments for AccessPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_managedredis_access_policy_assignment_access_policy_assignment_args_doc}
class const AccessPolicyAssignmentArgs({
  /// The ID of the Managed Redis instance. Changing this forces a new Access Policy Assignment to be created.
  required final pulumi.Input<String> managedRedisId,

  /// The object ID of the Azure Active Directory user, group, service principal, or managed identity to assign the access policy to. Changing this forces a new Access Policy Assignment to be created.
  ///
  /// &gt; **Note:** Access Policy Assignments are created on the `default` database of the Managed Redis instance.
  required final pulumi.Input<String> objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedRedisId': managedRedisId,
      'objectId': objectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedRedisId: pulumi.decodeInput(
        map['managedRedisId'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
    );
  }
}
