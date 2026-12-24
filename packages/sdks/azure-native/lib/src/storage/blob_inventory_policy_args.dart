// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blob_inventory_policy_schema.dart';

/// {@template pulumi_storage_blob_inventory_policy_args_doc}
/// The set of arguments for BlobInventoryPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_blob_inventory_policy_args_doc}
class const BlobInventoryPolicyArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the storage account blob inventory policy. It should always be 'default'
  final pulumi.Input<String?>? blobInventoryPolicyName,

  /// The storage account blob inventory policy object. It is composed of policy rules.
  required final pulumi.Input<BlobInventoryPolicySchema> policy,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'blobInventoryPolicyName': ?blobInventoryPolicyName,
      'policy':
          pulumi.Input.mapInputValue<
            BlobInventoryPolicySchema,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      blobInventoryPolicyName: pulumi.decodeOptionalInput(
        map['blobInventoryPolicyName'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeObjectInput(
        map['policy'],
        BlobInventoryPolicySchema.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
