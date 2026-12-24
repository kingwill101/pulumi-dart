// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBlobContainerImmutabilityPolicy.
class const GetBlobContainerImmutabilityPolicyResult({
  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to an append blob while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API.
  final bool? allowProtectedAppendWrites,

  /// This property can only be changed for unlocked time-based retention policies. When enabled, new blocks can be written to both 'Append and Bock Blobs' while maintaining immutability protection and compliance. Only new blocks can be added and any existing blocks cannot be modified or deleted. This property cannot be changed with ExtendImmutabilityPolicy API. The 'allowProtectedAppendWrites' and 'allowProtectedAppendWritesAll' properties are mutually exclusive.
  final bool? allowProtectedAppendWritesAll,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource Etag.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The immutability period for the blobs in the container since the policy creation, in days.
  final int? immutabilityPeriodSinceCreationInDays,

  /// The name of the resource
  final String? name,

  /// The ImmutabilityPolicy state of a blob container, possible values include: Locked and Unlocked.
  final String? state,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowProtectedAppendWrites': ?allowProtectedAppendWrites,
      'allowProtectedAppendWritesAll': ?allowProtectedAppendWritesAll,
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'immutabilityPeriodSinceCreationInDays':
          ?immutabilityPeriodSinceCreationInDays,
      'name': ?name,
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowProtectedAppendWrites: pulumi.decodeOptional(
        map['allowProtectedAppendWrites'],
        pulumi.decodeBool,
      ),
      allowProtectedAppendWritesAll: pulumi.decodeOptional(
        map['allowProtectedAppendWritesAll'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      immutabilityPeriodSinceCreationInDays: pulumi.decodeOptional(
        map['immutabilityPeriodSinceCreationInDays'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
