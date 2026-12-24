// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesImageOsDisk({
  /// the URI in Azure storage of the blob used to create the image.
  required final pulumi.Input<String> blobUri,

  /// the caching mode for the Data Disk.
  required final pulumi.Input<String> caching,

  /// the ID of the Disk Encryption Set used to encrypt this image.
  required final pulumi.Input<String> diskEncryptionSetId,

  /// the ID of the Managed Disk used as the Data Disk Image.
  required final pulumi.Input<String> managedDiskId,

  /// the State of the OS used in the Image.
  required final pulumi.Input<String> osState,

  /// the type of Operating System used on the OS Disk.
  required final pulumi.Input<String> osType,

  /// the size of this Data Disk in GB.
  required final pulumi.Input<int> sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobUri': blobUri,
      'caching': caching,
      'diskEncryptionSetId': diskEncryptionSetId,
      'managedDiskId': managedDiskId,
      'osState': osState,
      'osType': osType,
      'sizeGb': sizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobUri: pulumi.decodeInput(map['blobUri'], pulumi.decodeString),
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      diskEncryptionSetId: pulumi.decodeInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      managedDiskId: pulumi.decodeInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      osState: pulumi.decodeInput(map['osState'], pulumi.decodeString),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeInt),
    );
  }
}
