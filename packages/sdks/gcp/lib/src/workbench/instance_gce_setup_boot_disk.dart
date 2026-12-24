// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGceSetupBootDisk({
  /// Optional. Input only. Disk encryption method used on the boot and
  /// data disks, defaults to GMEK.
  /// Possible values are: `GMEK`, `CMEK`.
  final pulumi.Input<String?>? diskEncryption,

  /// Optional. The size of the boot disk in GB attached to this instance,
  /// up to a maximum of 64000 GB (64 TB). If not specified, this defaults to the
  /// recommended value of 150GB.
  final pulumi.Input<String?>? diskSizeGb,

  /// Optional. Indicates the type of the disk.
  /// Possible values are: `PD_STANDARD`, `PD_SSD`, `PD_BALANCED`, `PD_EXTREME`, `HYPERDISK_BALANCED`, `HYPERDISK_BALANCED_HIGH_AVAILABILITY`, `HYPERDISK_ML`.
  final pulumi.Input<String?>? diskType,

  /// 'Optional. The KMS key used to encrypt the disks, only
  /// applicable if diskEncryption is CMEK. Format: `projects/{project_id}/locations/{location}/keyRings/{key_ring_id}/cryptoKeys/{key_id}`
  /// Learn more about using your own encryption keys.'
  final pulumi.Input<String?>? kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryption': ?diskEncryption,
      'diskSizeGb': ?diskSizeGb,
      'diskType': ?diskType,
      'kmsKey': ?kmsKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryption: pulumi.decodeOptionalInput(
        map['diskEncryption'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeString,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
