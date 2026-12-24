// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_disks_disk_encryption_setting.dart';

class const GetManagedDisksDisk({
  required final pulumi.Input<String> createOption,

  /// The ID of the disk access resource for using private endpoints on disks.
  required final pulumi.Input<String> diskAccessId,

  /// The ID of the Disk Encryption Set used to encrypt this Managed Disk.
  required final pulumi.Input<String> diskEncryptionSetId,

  /// The number of IOPS allowed for this disk, where one operation can transfer between 4k and 256k bytes.
  required final pulumi.Input<int> diskIopsReadWrite,

  /// The bandwidth allowed for this disk.
  required final pulumi.Input<int> diskMbpsReadWrite,

  /// The size of the Managed Disk in gigabytes.
  required final pulumi.Input<int> diskSizeInGb,

  /// An `encryptionSettings` block as defined below.
  required final pulumi.Input<List<GetManagedDisksDiskEncryptionSetting>>
  encryptionSettings,
  required final pulumi.Input<String> id,

  /// The ID of the source image used for creating this Managed Disk.
  required final pulumi.Input<String> imageReferenceId,

  /// The Azure location of the Managed Disk.
  required final pulumi.Input<String> location,

  /// The name of the Managed Disk.
  required final pulumi.Input<String> name,

  /// Policy for accessing the disk via network.
  required final pulumi.Input<String> networkAccessPolicy,

  /// The operating system used for this Managed Disk.
  required final pulumi.Input<String> osType,

  /// The ID of an existing Managed Disk which this Disk was created from.
  required final pulumi.Input<String> sourceResourceId,

  /// The Source URI for this Managed Disk.
  required final pulumi.Input<String> sourceUri,

  /// The ID of the Storage Account where the `sourceUri` is located.
  required final pulumi.Input<String> storageAccountId,

  /// The storage account type for the Managed Disk.
  required final pulumi.Input<String> storageAccountType,

  /// A mapping of tags assigned to the resource.
  required final pulumi.Input<Map<String, String>> tags,

  /// A list of Availability Zones where the Managed Disk exists.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createOption': createOption,
      'diskAccessId': diskAccessId,
      'diskEncryptionSetId': diskEncryptionSetId,
      'diskIopsReadWrite': diskIopsReadWrite,
      'diskMbpsReadWrite': diskMbpsReadWrite,
      'diskSizeInGb': diskSizeInGb,
      'encryptionSettings':
          pulumi.Input.mapInputValue<
            List<GetManagedDisksDiskEncryptionSetting>,
            List<Map<String, dynamic>>
          >(
            encryptionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDisksDiskEncryptionSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'imageReferenceId': imageReferenceId,
      'location': location,
      'name': name,
      'networkAccessPolicy': networkAccessPolicy,
      'osType': osType,
      'sourceResourceId': sourceResourceId,
      'sourceUri': sourceUri,
      'storageAccountId': storageAccountId,
      'storageAccountType': storageAccountType,
      'tags': tags,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createOption: pulumi.decodeInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      diskAccessId: pulumi.decodeInput(
        map['diskAccessId'],
        pulumi.decodeString,
      ),
      diskEncryptionSetId: pulumi.decodeInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskIopsReadWrite: pulumi.decodeInput(
        map['diskIopsReadWrite'],
        pulumi.decodeInt,
      ),
      diskMbpsReadWrite: pulumi.decodeInput(
        map['diskMbpsReadWrite'],
        pulumi.decodeInt,
      ),
      diskSizeInGb: pulumi.decodeInput(map['diskSizeInGb'], pulumi.decodeInt),
      encryptionSettings: pulumi.decodeInput(
        map['encryptionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDisksDiskEncryptionSetting.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      imageReferenceId: pulumi.decodeInput(
        map['imageReferenceId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkAccessPolicy: pulumi.decodeInput(
        map['networkAccessPolicy'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      sourceUri: pulumi.decodeInput(map['sourceUri'], pulumi.decodeString),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
