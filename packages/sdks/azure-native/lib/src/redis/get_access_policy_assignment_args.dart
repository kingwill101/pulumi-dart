// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_get_access_policy_assignment_args_doc}
/// Arguments for getAccessPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_redis_get_access_policy_assignment_args_doc}
class const GetAccessPolicyAssignmentArgs({
  /// The name of the access policy assignment.
  required final pulumi.Input<String> accessPolicyAssignmentName,

  /// The name of the Redis cache.
  required final pulumi.Input<String> cacheName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyAssignmentName': accessPolicyAssignmentName,
      'cacheName': cacheName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyAssignmentName: pulumi.decodeInput(
        map['accessPolicyAssignmentName'],
        pulumi.decodeString,
      ),
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
