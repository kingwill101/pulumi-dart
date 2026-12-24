// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageAzureV2 Managed disk details.
class const InMageAzureV2ManagedDiskDetailsResponse({
  /// The DiskEncryptionSet ARM ID.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk id.
  final pulumi.Input<String?>? diskId,

  /// The replica disk type.
  final pulumi.Input<String?>? replicaDiskType,

  /// Seed managed disk Id.
  final pulumi.Input<String?>? seedManagedDiskId,

  /// The target disk name.
  final pulumi.Input<String?>? targetDiskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskId': ?diskId,
      'replicaDiskType': ?replicaDiskType,
      'seedManagedDiskId': ?seedManagedDiskId,
      'targetDiskName': ?targetDiskName,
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
      seedManagedDiskId: pulumi.decodeOptionalInput(
        map['seedManagedDiskId'],
        pulumi.decodeString,
      ),
      targetDiskName: pulumi.decodeOptionalInput(
        map['targetDiskName'],
        pulumi.decodeString,
      ),
    );
  }
}
