// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RevisionAssetsAssetImportAssetsFromSignedUrl({
  /// The name of the file to import.
  required final pulumi.Input<String> filename,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filename': filename};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filename: pulumi.decodeInput(map['filename'], pulumi.decodeString),
    );
  }
}
