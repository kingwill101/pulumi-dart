// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageDataDisk({
  /// Specifies the URI in Azure storage of the blob that you want to use to create the image.
  final pulumi.Input<String?>? blobUri,

  /// Specifies the caching mode as `ReadWrite`, `ReadOnly`, or `None`. Defaults to `None`.
  final pulumi.Input<String?>? caching,

  /// The ID of the Disk Encryption Set which should be used to encrypt this disk. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? diskEncryptionSetId,

  /// Specifies the logical unit number of the data disk.
  final pulumi.Input<int?>? lun,

  /// Specifies the ID of the managed disk resource that you want to use to create the image. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managedDiskId,

  /// Specifies the size of the image to be created. The target size can't be smaller than the source size.
  final pulumi.Input<int?>? sizeGb,

  /// The type of Storage Disk to use. Possible values are `Premium_LRS`, `PremiumV2_LRS`, `Premium_ZRS`, `Standard_LRS`, `StandardSSD_LRS`, `StandardSSD_ZRS` and `UltraSSD_LRS`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobUri': ?blobUri,
      'caching': ?caching,
      'diskEncryptionSetId': ?diskEncryptionSetId,
      'lun': ?lun,
      'managedDiskId': ?managedDiskId,
      'sizeGb': ?sizeGb,
      'storageType': storageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobUri: pulumi.decodeOptionalInput(map['blobUri'], pulumi.decodeString),
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      diskEncryptionSetId: pulumi.decodeOptionalInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      managedDiskId: pulumi.decodeOptionalInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeInt),
      storageType: pulumi.decodeInput(map['storageType'], pulumi.decodeString),
    );
  }
}
