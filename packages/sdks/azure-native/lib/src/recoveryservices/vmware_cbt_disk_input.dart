// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMwareCbt disk input.
class const VMwareCbtDiskInput({
  /// The DiskEncryptionSet ARM Id.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// The disk Id.
  required final pulumi.Input<String> diskId,

  /// The disk type.
  final pulumi.Input<dynamic>? diskType,

  /// A value indicating whether the disk is the OS disk.
  required final pulumi.Input<String> isOSDisk,

  /// The log storage account ARM Id.
  required final pulumi.Input<String> logStorageAccountId,

  /// The key vault secret name of the log storage account.
  required final pulumi.Input<String> logStorageAccountSasSecretName,

  /// The logical sector size (in bytes), 512 by default.
  final pulumi.Input<int?>? sectorSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'diskId': diskId,
      'diskType': ?diskType,
      'isOSDisk': isOSDisk,
      'logStorageAccountId': logStorageAccountId,
      'logStorageAccountSasSecretName': logStorageAccountSasSecretName,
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
      diskType: pulumi.decodeOptionalInput(map['diskType'], (value) => value),
      isOSDisk: pulumi.decodeInput(map['isOSDisk'], pulumi.decodeString),
      logStorageAccountId: pulumi.decodeInput(
        map['logStorageAccountId'],
        pulumi.decodeString,
      ),
      logStorageAccountSasSecretName: pulumi.decodeInput(
        map['logStorageAccountSasSecretName'],
        pulumi.decodeString,
      ),
      sectorSizeInBytes: pulumi.decodeOptionalInput(
        map['sectorSizeInBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
