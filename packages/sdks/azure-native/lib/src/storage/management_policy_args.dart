// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_schema.dart';

/// {@template pulumi_storage_management_policy_args_doc}
/// The set of arguments for ManagementPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_management_policy_args_doc}
class const ManagementPolicyArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the Storage Account Management Policy. It should always be 'default'
  final pulumi.Input<String?>? managementPolicyName,

  /// The Storage Account ManagementPolicy, in JSON format. See more details in: https://learn.microsoft.com/azure/storage/blobs/lifecycle-management-overview.
  required final pulumi.Input<ManagementPolicySchema> policy,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'managementPolicyName': ?managementPolicyName,
      'policy':
          pulumi.Input.mapInputValue<
            ManagementPolicySchema,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      managementPolicyName: pulumi.decodeOptionalInput(
        map['managementPolicyName'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeObjectInput(
        map['policy'],
        ManagementPolicySchema.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
