// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk input details.
class const HyperVReplicaAzureDiskInputDetails({
  /// The DiskEncryptionSet ARM ID.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The DiskId.
  final pulumi.Input<String?>? diskId,

  /// The disk type.
  final pulumi.Input<dynamic>? diskType,

  /// The LogStorageAccountId.
  final pulumi.Input<String?>? logStorageAccountId,

  /// The logical sector size (in bytes), 512 by default.
  final pulumi.Input<int?>? sectorSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskId': ?diskId,
      'diskType': ?diskType,
      'logStorageAccountId': ?logStorageAccountId,
      'sectorSizeInBytes': ?sectorSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      diskType: pulumi.decodeOptionalInput(map['diskType'], (value) => value),
      logStorageAccountId: pulumi.decodeOptionalInput(
        map['logStorageAccountId'],
        pulumi.decodeString,
      ),
      sectorSizeInBytes: pulumi.decodeOptionalInput(
        map['sectorSizeInBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
