// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_disk_encryption_setting.dart';

/// Result data returned by getManagedDisk.
class const GetManagedDiskResult({
  final String? createOption,

  /// The ID of the disk access resource for using private endpoints on disks.
  final String? diskAccessId,

  /// The ID of the Disk Encryption Set used to encrypt this Managed Disk.
  final String? diskEncryptionSetId,

  /// The number of IOPS allowed for this disk, where one operation can transfer between 4k and 256k bytes.
  final int? diskIopsReadWrite,

  /// The bandwidth allowed for this disk.
  final int? diskMbpsReadWrite,

  /// The size of the Managed Disk in gigabytes.
  final int? diskSizeGb,

  /// A `encryptionSettings` block as defined below.
  final List<GetManagedDiskEncryptionSetting>? encryptionSettings,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the source image used for creating this Managed Disk.
  final String? imageReferenceId,

  /// The Azure location of the Managed Disk.
  final String? location,
  final String? name,

  /// Policy for accessing the disk via network.
  final String? networkAccessPolicy,

  /// The operating system used for this Managed Disk.
  final String? osType,
  final String? resourceGroupName,

  /// The ID of an existing Managed Disk which this Disk was created from.
  final String? sourceResourceId,

  /// The Source URI for this Managed Disk.
  final String? sourceUri,

  /// The ID of the Storage Account where the `sourceUri` is located.
  final String? storageAccountId,

  /// The storage account type for the Managed Disk.
  final String? storageAccountType,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// A list of Availability Zones where the Managed Disk exists.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createOption': ?createOption,
      'diskAccessId': ?diskAccessId,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskIopsReadWrite': ?diskIopsReadWrite,
      'diskMbpsReadWrite': ?diskMbpsReadWrite,
      'diskSizeGb': ?diskSizeGb,
      'encryptionSettings': ?switch (encryptionSettings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedDiskEncryptionSetting,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'imageReferenceId': ?imageReferenceId,
      'location': ?location,
      'name': ?name,
      'networkAccessPolicy': ?networkAccessPolicy,
      'osType': ?osType,
      'resourceGroupName': ?resourceGroupName,
      'sourceResourceId': ?sourceResourceId,
      'sourceUri': ?sourceUri,
      'storageAccountId': ?storageAccountId,
      'storageAccountType': ?storageAccountType,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createOption: pulumi.decodeOptional(
        map['createOption'],
        pulumi.decodeString,
      ),
      diskAccessId: pulumi.decodeOptional(
        map['diskAccessId'],
        pulumi.decodeString,
      ),
      diskEncryptionSetId: pulumi.decodeOptional(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskIopsReadWrite: pulumi.decodeOptional(
        map['diskIopsReadWrite'],
        pulumi.decodeInt,
      ),
      diskMbpsReadWrite: pulumi.decodeOptional(
        map['diskMbpsReadWrite'],
        pulumi.decodeInt,
      ),
      diskSizeGb: pulumi.decodeOptional(map['diskSizeGb'], pulumi.decodeInt),
      encryptionSettings: pulumi.decodeOptional(
        map['encryptionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDiskEncryptionSetting.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageReferenceId: pulumi.decodeOptional(
        map['imageReferenceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAccessPolicy: pulumi.decodeOptional(
        map['networkAccessPolicy'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceResourceId: pulumi.decodeOptional(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sourceUri: pulumi.decodeOptional(map['sourceUri'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeOptional(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
