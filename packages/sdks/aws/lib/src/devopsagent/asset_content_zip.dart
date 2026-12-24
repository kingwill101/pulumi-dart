// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssetContentZip({
  /// Base64-encoded ZIP archive. Use `filebase64()` to load a local ZIP file.
  required final pulumi.Input<String> zipFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zipFile': zipFile};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zipFile: pulumi.decodeInput(map['zipFile'], pulumi.decodeString),
    );
  }
}
