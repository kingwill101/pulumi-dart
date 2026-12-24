// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_set_identity.dart';
import 'key_for_disk_encryption_set.dart';

/// {@template pulumi_compute_disk_encryption_set_args_doc}
/// The set of arguments for DiskEncryptionSet.
/// {@endtemplate}
/// {@macro pulumi_compute_disk_encryption_set_args_doc}
class const DiskEncryptionSetArgs({
  /// The key vault key which is currently used by this disk encryption set.
  final pulumi.Input<KeyForDiskEncryptionSet?>? activeKey,

  /// The name of the disk encryption set that is being created. The name can't be changed after the disk encryption set is created. Supported characters for the name are a-z, A-Z, 0-9, _ and -. The maximum name length is 80 characters.
  final pulumi.Input<String?>? diskEncryptionSetName,

  /// The type of key used to encrypt the data of the disk.
  final pulumi.Input<dynamic>? encryptionType,

  /// Multi-tenant application client id to access key vault in a different tenant. Setting the value to 'None' will clear the property.
  final pulumi.Input<String?>? federatedClientId,

  /// The managed identity for the disk encryption set. It should be given permission on the key vault before it can be used to encrypt disks.
  final pulumi.Input<EncryptionSetIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Set this flag to true to enable auto-updating of this disk encryption set to the latest key version.
  final pulumi.Input<bool?>? rotationToLatestKeyVersionEnabled,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeKey':
          ?pulumi.Input.mapOptionalInputValue<
            KeyForDiskEncryptionSet,
            Map<String, dynamic>
          >(activeKey, (value) => value.toMap()),
      'diskEncryptionSetName': ?diskEncryptionSetName,
      'encryptionType': ?encryptionType,
      'federatedClientId': ?federatedClientId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionSetIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'rotationToLatestKeyVersionEnabled': ?rotationToLatestKeyVersionEnabled,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeKey: pulumi.decodeOptionalObjectInput(
        map['activeKey'],
        KeyForDiskEncryptionSet.fromMap,
      ),
      diskEncryptionSetName: pulumi.decodeOptionalInput(
        map['diskEncryptionSetName'],
        pulumi.decodeString,
      ),
      encryptionType: pulumi.decodeOptionalInput(
        map['encryptionType'],
        (value) => value,
      ),
      federatedClientId: pulumi.decodeOptionalInput(
        map['federatedClientId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EncryptionSetIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rotationToLatestKeyVersionEnabled: pulumi.decodeOptionalInput(
        map['rotationToLatestKeyVersionEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
