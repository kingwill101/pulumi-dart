// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotExampleMessageChunkImage({
  /// (Output)
  /// Raw bytes of the image.
  final pulumi.Input<String?>? data,

  /// (Output)
  /// The IANA standard MIME type of the source data.
  /// Supported image types includes:
  /// * image/png
  /// * image/jpeg
  /// * image/webp
  final pulumi.Input<String?>? mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'data': ?data, 'mimeType': ?mimeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      mimeType: pulumi.decodeOptionalInput(
        map['mimeType'],
        pulumi.decodeString,
      ),
    );
  }
}
