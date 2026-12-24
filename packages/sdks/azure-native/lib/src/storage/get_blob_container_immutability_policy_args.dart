// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_blob_container_immutability_policy_args_doc}
/// Arguments for getBlobContainerImmutabilityPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_get_blob_container_immutability_policy_args_doc}
class const GetBlobContainerImmutabilityPolicyArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// The name of the blob container within the specified storage account. Blob container names must be between 3 and 63 characters in length and use numbers, lower-case letters and dash (-) only. Every dash (-) character must be immediately preceded and followed by a letter or number.
  required final pulumi.Input<String> containerName,

  /// The name of the blob container immutabilityPolicy within the specified storage account. ImmutabilityPolicy Name must be 'default'
  required final pulumi.Input<String> immutabilityPolicyName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'containerName': containerName,
      'immutabilityPolicyName': immutabilityPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      immutabilityPolicyName: pulumi.decodeInput(
        map['immutabilityPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
