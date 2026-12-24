// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managedredis_get_access_policy_assignment_get_access_policy_assignment_args_doc}
/// Arguments for getAccessPolicyAssignment.
/// {@endtemplate}
/// {@macro pulumi_managedredis_get_access_policy_assignment_get_access_policy_assignment_args_doc}
class const GetAccessPolicyAssignmentArgs({
  /// The name of the Managed Redis instance.
  required final pulumi.Input<String> managedRedisName,

  /// The object ID of the Azure Active Directory user, group, service principal, or managed identity.
  required final pulumi.Input<String> objectId,

  /// The name of the Resource Group where the Managed Redis instance exists.
  ///
  /// &gt; **Note:** This data source retrieves Access Policy Assignments from the `default` database of the Managed Redis instance.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedRedisName': managedRedisName,
      'objectId': objectId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedRedisName: pulumi.decodeInput(
        map['managedRedisName'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
