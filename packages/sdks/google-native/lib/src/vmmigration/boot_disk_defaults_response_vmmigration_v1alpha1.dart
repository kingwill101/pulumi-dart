// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_image_defaults_response_vmmigration_v1alpha1.dart';
import 'encryption_response_vmmigration_v1alpha1.dart';

/// BootDiskDefaults hold information about the boot disk of a VM.
class const BootDiskDefaultsResponseVmmigrationV1alpha1({
  /// Optional. Specifies a unique device name of your choice that is reflected into the /dev/disk/by-id/google-* tree of a Linux operating system running within the instance. If not specified, the server chooses a default device name to apply to this disk, in the form persistent-disk-x, where x is a number assigned by Google Compute Engine. This field is only applicable for persistent disks.
  required final pulumi.Input<String> deviceName,

  /// Optional. The name of the disk.
  required final pulumi.Input<String> diskName,

  /// Optional. The type of disk provisioning to use for the VM.
  required final pulumi.Input<String> diskType,

  /// Optional. The encryption to apply to the boot disk.
  required final pulumi.Input<EncryptionResponseVmmigrationV1alpha1> encryption,

  /// The image to use when creating the disk.
  required final pulumi.Input<DiskImageDefaultsResponseVmmigrationV1alpha1>
  image,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceName': deviceName,
      'diskName': diskName,
      'diskType': diskType,
      'encryption':
          pulumi.Input.mapInputValue<
            EncryptionResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'image':
          pulumi.Input.mapInputValue<
            DiskImageDefaultsResponseVmmigrationV1alpha1,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceName: pulumi.decodeInput(map['deviceName'], pulumi.decodeString),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      encryption: pulumi.decodeObjectInput(
        map['encryption'],
        EncryptionResponseVmmigrationV1alpha1.fromMap,
      ),
      image: pulumi.decodeObjectInput(
        map['image'],
        DiskImageDefaultsResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
