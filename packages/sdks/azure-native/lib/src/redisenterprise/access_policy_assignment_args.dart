// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy_assignment_properties_user.dart';

/// {@template pulumi_redisenterprise_access_policy_assignment_args_doc}
/// The set of arguments for AccessPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_redisenterprise_access_policy_assignment_args_doc}
class const AccessPolicyAssignmentArgs({
  /// The name of the Redis Enterprise database access policy assignment.
  final pulumi.Input<String?>? accessPolicyAssignmentName,

  /// Name of access policy under specific access policy assignment. Only "default" policy is supported for now.
  required final pulumi.Input<String> accessPolicyName,

  /// The name of the Redis Enterprise cluster. Name must be 1-60 characters long. Allowed characters(A-Z, a-z, 0-9) and hyphen(-). There can be no leading nor trailing nor consecutive hyphens
  required final pulumi.Input<String> clusterName,

  /// The name of the Redis Enterprise database.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The user associated with the access policy.
  required final pulumi.Input<AccessPolicyAssignmentPropertiesUser> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyAssignmentName': ?accessPolicyAssignmentName,
      'accessPolicyName': accessPolicyName,
      'clusterName': clusterName,
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'user':
          pulumi.Input.mapInputValue<
            AccessPolicyAssignmentPropertiesUser,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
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
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeObjectInput(
        map['user'],
        AccessPolicyAssignmentPropertiesUser.fromMap,
      ),
    );
  }
}
