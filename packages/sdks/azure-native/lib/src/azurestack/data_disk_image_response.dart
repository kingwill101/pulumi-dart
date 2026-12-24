// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data disk image.
class const DataDiskImageResponse({
  /// The LUN.
  required final pulumi.Input<int> lun,

  /// SAS key for source blob.
  required final pulumi.Input<String> sourceBlobSasUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lun': lun, 'sourceBlobSasUri': sourceBlobSasUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      sourceBlobSasUri: pulumi.decodeInput(
        map['sourceBlobSasUri'],
        pulumi.decodeString,
      ),
    );
  }
}
