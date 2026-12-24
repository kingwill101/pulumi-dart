// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hyper-V Managed disk details.
class const HyperVReplicaAzureManagedDiskDetailsResponse({
  /// The disk encryption set ARM Id.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk Id.
  final pulumi.Input<String?>? diskId,

  /// The replica disk type.
  final pulumi.Input<String?>? replicaDiskType,

  /// The logical sector size (in bytes), 512 by default.
  final pulumi.Input<int?>? sectorSizeInBytes,

  /// Seed managed disk Id.
  final pulumi.Input<String?>? seedManagedDiskId,

  /// The disk type.
  final pulumi.Input<String?>? targetDiskAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskId': ?diskId,
      'replicaDiskType': ?replicaDiskType,
      'sectorSizeInBytes': ?sectorSizeInBytes,
      'seedManagedDiskId': ?seedManagedDiskId,
      'targetDiskAccountType': ?targetDiskAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      replicaDiskType: pulumi.decodeOptionalInput(
        map['replicaDiskType'],
        pulumi.decodeString,
      ),
      sectorSizeInBytes: pulumi.decodeOptionalInput(
        map['sectorSizeInBytes'],
        pulumi.decodeInt,
      ),
      seedManagedDiskId: pulumi.decodeOptionalInput(
        map['seedManagedDiskId'],
        pulumi.decodeString,
      ),
      targetDiskAccountType: pulumi.decodeOptionalInput(
        map['targetDiskAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
