// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcm disk input.
class const InMageRcmDiskInput({
  /// The DiskEncryptionSet ARM Id.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk Id.
  required final pulumi.Input<String> diskId,

  /// The disk type.
  required final pulumi.Input<dynamic> diskType,

  /// The log storage account ARM Id.
  required final pulumi.Input<String> logStorageAccountId,

  /// The logical sector size (in bytes), 512 by default.
  final pulumi.Input<int?>? sectorSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskId': diskId,
      'diskType': diskType,
      'logStorageAccountId': logStorageAccountId,
      'sectorSizeInBytes': ?sectorSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskType: pulumi.decodeInput(map['diskType'], (value) => value),
      logStorageAccountId: pulumi.decodeInput(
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
