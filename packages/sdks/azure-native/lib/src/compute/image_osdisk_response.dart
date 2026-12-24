// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_encryption_set_parameters_response.dart';
import 'sub_resource_response.dart';

/// Describes an Operating System disk.
class const ImageOSDiskResponse({
  /// The Virtual Hard Disk.
  final pulumi.Input<String?>? blobUri,

  /// Specifies the caching requirements. Possible values are: **None,** **ReadOnly,** **ReadWrite.** The default values are: **None for Standard storage. ReadOnly for Premium storage.**
  final pulumi.Input<String?>? caching,

  /// Specifies the customer managed disk encryption set resource id for the managed image disk.
  final pulumi.Input<DiskEncryptionSetParametersResponse?>? diskEncryptionSet,

  /// Specifies the size of empty data disks in gigabytes. This element can be used to overwrite the name of the disk in a virtual machine image. This value cannot be larger than 1023 GB.
  final pulumi.Input<int?>? diskSizeGB,

  /// The managedDisk.
  final pulumi.Input<SubResourceResponse?>? managedDisk,

  /// The OS State. For managed images, use Generalized.
  required final pulumi.Input<String> osState,

  /// This property allows you to specify the type of the OS that is included in the disk if creating a VM from a custom image. Possible values are: **Windows,** **Linux.**
  required final pulumi.Input<String> osType,

  /// The snapshot.
  final pulumi.Input<SubResourceResponse?>? snapshot,

  /// Specifies the storage account type for the managed disk. NOTE: UltraSSD_LRS can only be used with data disks, it cannot be used with OS Disk.
  final pulumi.Input<String?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobUri': ?blobUri,
      'caching': ?caching,
      'diskEncryptionSet':
          ?pulumi.Input.mapOptionalInputValue<
            DiskEncryptionSetParametersResponse,
            Map<String, dynamic>
          >(diskEncryptionSet, (value) => value.toMap()),
      'diskSizeGB': ?diskSizeGB,
      'managedDisk':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(managedDisk, (value) => value.toMap()),
      'osState': osState,
      'osType': osType,
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobUri: pulumi.decodeOptionalInput(map['blobUri'], pulumi.decodeString),
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      diskEncryptionSet: pulumi.decodeOptionalObjectInput(
        map['diskEncryptionSet'],
        DiskEncryptionSetParametersResponse.fromMap,
      ),
      diskSizeGB: pulumi.decodeOptionalInput(
        map['diskSizeGB'],
        pulumi.decodeInt,
      ),
      managedDisk: pulumi.decodeOptionalObjectInput(
        map['managedDisk'],
        SubResourceResponse.fromMap,
      ),
      osState: pulumi.decodeInput(map['osState'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        SubResourceResponse.fromMap,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
