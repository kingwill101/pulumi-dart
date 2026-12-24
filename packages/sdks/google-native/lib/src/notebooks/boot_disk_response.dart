// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a boot disk.
class const BootDiskResponse({
  /// Optional. Input only. Disk encryption method used on the boot and data disks, defaults to GMEK.
  required final pulumi.Input<String> diskEncryption,

  /// Optional. The size of the boot disk in GB attached to this instance, up to a maximum of 64000 GB (64 TB). If not specified, this defaults to the recommended value of 150GB.
  required final pulumi.Input<String> diskSizeGb,

  /// Optional. Indicates the type of the disk.
  required final pulumi.Input<String> diskType,

  /// Optional. Input only. The KMS key used to encrypt the disks, only applicable if disk_encryption is CMEK. Format: `projects/{project_id}/locations/{location}/keyRings/{key_ring_id}/cryptoKeys/{key_id}` Learn more about using your own encryption keys.
  required final pulumi.Input<String> kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryption': diskEncryption,
      'diskSizeGb': diskSizeGb,
      'diskType': diskType,
      'kmsKey': kmsKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryption: pulumi.decodeInput(
        map['diskEncryption'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeString),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
