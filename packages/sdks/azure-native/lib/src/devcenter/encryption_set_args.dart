// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';

/// {@template pulumi_devcenter_encryption_set_args_doc}
/// The set of arguments for EncryptionSet.
/// {@endtemplate}
/// {@macro pulumi_devcenter_encryption_set_args_doc}
class const EncryptionSetArgs({
  /// The name of the devcenter.
  required final pulumi.Input<String> devCenterName,

  /// Devbox disk encryption enable or disable status. Indicates if Devbox disks encryption using DevCenter CMK is enabled or not.
  final pulumi.Input<dynamic>? devboxDisksEncryptionEnableStatus,

  /// The name of the devcenter encryption set.
  final pulumi.Input<String?>? encryptionSetName,

  /// Managed identity properties
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Key encryption key Url, versioned or non-versioned. Ex: https://contosovault.vault.azure.net/keys/contosokek/562a4bb76b524a1493a6afe8e536ee78 or https://contosovault.vault.azure.net/keys/contosokek.
  final pulumi.Input<String?>? keyEncryptionKeyUrl,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterName': devCenterName,
      'devboxDisksEncryptionEnableStatus': ?devboxDisksEncryptionEnableStatus,
      'encryptionSetName': ?encryptionSetName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyEncryptionKeyUrl': ?keyEncryptionKeyUrl,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterName: pulumi.decodeInput(
        map['devCenterName'],
        pulumi.decodeString,
      ),
      devboxDisksEncryptionEnableStatus: pulumi.decodeOptionalInput(
        map['devboxDisksEncryptionEnableStatus'],
        (value) => value,
      ),
      encryptionSetName: pulumi.decodeOptionalInput(
        map['encryptionSetName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      keyEncryptionKeyUrl: pulumi.decodeOptionalInput(
        map['keyEncryptionKeyUrl'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
