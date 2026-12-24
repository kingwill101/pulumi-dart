// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_access_policy_assignment_args_doc}
/// The set of arguments for AccessPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_redis_access_policy_assignment_args_doc}
class const AccessPolicyAssignmentArgs({
  /// The name of the access policy assignment.
  final pulumi.Input<String?>? accessPolicyAssignmentName,

  /// The name of the access policy that is being assigned
  required final pulumi.Input<String> accessPolicyName,

  /// The name of the Redis cache.
  required final pulumi.Input<String> cacheName,

  /// Object Id to assign access policy to
  required final pulumi.Input<String> objectId,

  /// User friendly name for object id. Also represents username for token based authentication
  required final pulumi.Input<String> objectIdAlias,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyAssignmentName': ?accessPolicyAssignmentName,
      'accessPolicyName': accessPolicyName,
      'cacheName': cacheName,
      'objectId': objectId,
      'objectIdAlias': objectIdAlias,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyAssignmentName: pulumi.decodeOptionalInput(
        map['accessPolicyAssignmentName'],
        pulumi.decodeString,
      ),
      accessPolicyName: pulumi.decodeInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      objectIdAlias: pulumi.decodeInput(
        map['objectIdAlias'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
