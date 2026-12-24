// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_blob_container_immutability_policy_args_doc}
/// The set of arguments for BlobContainerImmutabilityPolicy.
/// {@endtemplate}
/// {@macro pulumi_storage_blob_container_immutability_policy_args_doc}
class const BlobContainerImmutabilityPolicyArgs({
  /// The name of the storage account within the specified resource group. Storage account names must be between 3 and 24 characters in length and use numbers and lower-case letters only.
  required final pulumi.Input<String> accountName,

  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to an append blob while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API.
  final pulumi.Input<bool?>? allowProtectedAppendWrites,

  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to both 'Append and Bock Blobs' while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API. The 'allowProtectedAppendWrites' and 'allowProtectedAppendWritesAll' properties are mutually exclusive.
  final pulumi.Input<bool?>? allowProtectedAppendWritesAll,

  /// The name of the blob container within the specified storage account. Blob container names must be between 3 and 63 characters in length and use numbers, lower-case letters and dash (-) only. Every dash (-) character must be immediately preceded and followed by a letter or number.
  required final pulumi.Input<String> containerName,

  /// The immutability period for the blobs in the container since the policy creation, in days.
  final pulumi.Input<int?>? immutabilityPeriodSinceCreationInDays,

  /// The name of the blob container immutabilityPolicy within the specified storage account. ImmutabilityPolicy Name must be 'default'
  final pulumi.Input<String?>? immutabilityPolicyName,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'allowProtectedAppendWrites': ?allowProtectedAppendWrites,
      'allowProtectedAppendWritesAll': ?allowProtectedAppendWritesAll,
      'containerName': containerName,
      'immutabilityPeriodSinceCreationInDays':
          ?immutabilityPeriodSinceCreationInDays,
      'immutabilityPolicyName': ?immutabilityPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      allowProtectedAppendWrites: pulumi.decodeOptionalInput(
        map['allowProtectedAppendWrites'],
        pulumi.decodeBool,
      ),
      allowProtectedAppendWritesAll: pulumi.decodeOptionalInput(
        map['allowProtectedAppendWritesAll'],
        pulumi.decodeBool,
      ),
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      immutabilityPeriodSinceCreationInDays: pulumi.decodeOptionalInput(
        map['immutabilityPeriodSinceCreationInDays'],
        pulumi.decodeInt,
      ),
      immutabilityPolicyName: pulumi.decodeOptionalInput(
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
