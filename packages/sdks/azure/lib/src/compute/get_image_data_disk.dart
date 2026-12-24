// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImageDataDisk({
  /// the URI in Azure storage of the blob used to create the image.
  required final pulumi.Input<String> blobUri,

  /// the caching mode for the Data Disk, such as `ReadWrite`, `ReadOnly`, or `None`.
  required final pulumi.Input<String> caching,

  /// the logical unit number of the data disk.
  required final pulumi.Input<int> lun,

  /// the ID of the Managed Disk used as the Data Disk Image.
  required final pulumi.Input<String> managedDiskId,

  /// the size of this Data Disk in GB.
  required final pulumi.Input<int> sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobUri': blobUri,
      'caching': caching,
      'lun': lun,
      'managedDiskId': managedDiskId,
      'sizeGb': sizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobUri: pulumi.decodeInput(map['blobUri'], pulumi.decodeString),
      caching: pulumi.decodeInput(map['caching'], pulumi.decodeString),
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      managedDiskId: pulumi.decodeInput(
        map['managedDiskId'],
        pulumi.decodeString,
      ),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeInt),
    );
  }
}
