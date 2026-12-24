// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_error_response.dart';
import 'encryption_set_identity_response.dart';
import 'key_for_disk_encryption_set_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDiskEncryptionSet.
class const GetDiskEncryptionSetResult({
  /// The key vault key which is currently used by this disk encryption set.
  final KeyForDiskEncryptionSetResponse? activeKey,

  /// The error that was encountered during auto-key rotation. If an error is present, then auto-key rotation will not be attempted until the error on this disk encryption set is fixed.
  final ApiErrorResponse? autoKeyRotationError,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The type of key used to encrypt the data of the disk.
  final String? encryptionType,

  /// Multi-tenant application client id to access key vault in a different tenant. Setting the value to 'None' will clear the property.
  final String? federatedClientId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The managed identity for the disk encryption set. It should be given permission on the key vault before it can be used to encrypt disks.
  final EncryptionSetIdentityResponse? identity,

  /// The time when the active key of this disk encryption set was updated.
  final String? lastKeyRotationTimestamp,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// A readonly collection of key vault keys previously used by this disk encryption set while a key rotation is in progress. It will be empty if there is no ongoing key rotation.
  final List<KeyForDiskEncryptionSetResponse>? previousKeys,

  /// The disk encryption set provisioning state.
  final String? provisioningState,

  /// Set this flag to true to enable auto-updating of this disk encryption set to the latest key version.
  final bool? rotationToLatestKeyVersionEnabled,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeKey': ?activeKey?.toMap(),
      'autoKeyRotationError': ?autoKeyRotationError?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'encryptionType': ?encryptionType,
      'federatedClientId': ?federatedClientId,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'lastKeyRotationTimestamp': ?lastKeyRotationTimestamp,
      'location': ?location,
      'name': ?name,
      'previousKeys': ?switch (previousKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            KeyForDiskEncryptionSetResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'rotationToLatestKeyVersionEnabled': ?rotationToLatestKeyVersionEnabled,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeKey: pulumi.decodeNullableObject(
        map['activeKey'],
        KeyForDiskEncryptionSetResponse.fromMap,
      ),
      autoKeyRotationError: pulumi.decodeNullableObject(
        map['autoKeyRotationError'],
        ApiErrorResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      encryptionType: pulumi.decodeOptional(
        map['encryptionType'],
        pulumi.decodeString,
      ),
      federatedClientId: pulumi.decodeOptional(
        map['federatedClientId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        EncryptionSetIdentityResponse.fromMap,
      ),
      lastKeyRotationTimestamp: pulumi.decodeOptional(
        map['lastKeyRotationTimestamp'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      previousKeys: pulumi.decodeOptional(
        map['previousKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          KeyForDiskEncryptionSetResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rotationToLatestKeyVersionEnabled: pulumi.decodeOptional(
        map['rotationToLatestKeyVersionEnabled'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
