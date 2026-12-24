// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'caching_types.dart';
import 'disk_encryption_set_parameters.dart';
import 'operating_system_state_types.dart';
import 'operating_system_types.dart';
import 'sub_resource.dart';

/// Describes an Operating System disk.
class const ImageOSDisk({
  /// The Virtual Hard Disk.
  final pulumi.Input<String?>? blobUri,

  /// Specifies the caching requirements. Possible values are: **None,** **ReadOnly,** **ReadWrite.** The default values are: **None for Standard storage. ReadOnly for Premium storage.**
  final pulumi.Input<CachingTypes?>? caching,

  /// Specifies the customer managed disk encryption set resource id for the managed image disk.
  final pulumi.Input<DiskEncryptionSetParameters?>? diskEncryptionSet,

  /// Specifies the size of empty data disks in gigabytes. This element can be used to overwrite the name of the disk in a virtual machine image. This value cannot be larger than 1023 GB.
  final pulumi.Input<int?>? diskSizeGB,

  /// The managedDisk.
  final pulumi.Input<SubResource?>? managedDisk,

  /// The OS State. For managed images, use Generalized.
  required final pulumi.Input<OperatingSystemStateTypes> osState,

  /// This property allows you to specify the type of the OS that is included in the disk if creating a VM from a custom image. Possible values are: **Windows,** **Linux.**
  required final pulumi.Input<OperatingSystemTypes> osType,

  /// The snapshot.
  final pulumi.Input<SubResource?>? snapshot,

  /// Specifies the storage account type for the managed disk. NOTE: UltraSSD_LRS can only be used with data disks, it cannot be used with OS Disk.
  final pulumi.Input<dynamic>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobUri': ?blobUri,
      'caching': ?pulumi.Input.mapOptionalInputValue<CachingTypes, String>(
        caching,
        (value) => value.wireValue,
      ),
      'diskEncryptionSet':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionSetParameters,
            Map<String, dynamic>
          >(diskEncryptionSet, (value) => value.toMap()),
      'diskSizeGB': ?diskSizeGB,
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'osState': pulumi.Input.mapInputValue<OperatingSystemStateTypes, String>(
        osState,
        (value) => value.wireValue,
      ),
      'osType': pulumi.Input.mapInputValue<OperatingSystemTypes, String>(
        osType,
        (value) => value.wireValue,
      ),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobUri: pulumi.decodeOptionalInput(map['blobUri'], pulumi.decodeString),
      caching: pulumi.decodeEnumOptionalInput(
        map['caching'],
        CachingTypes.fromValue,
      ),
      diskEncryptionSet: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionSet'],
        DiskEncryptionSetParameters.fromMap,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        SubResource.fromMap,
      ),
      osState: pulumi.decodeEnumInput(
        map['osState'],
        OperatingSystemStateTypes.fromValue,
      ),
      osType: pulumi.decodeEnumInput(
        map['osType'],
        OperatingSystemTypes.fromValue,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        SubResource.fromMap,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        (value) => value,
      ),
    );
  }
}
