// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExampleMessageChunkImage({
  /// The alternative text for the image.
  final pulumi.Input<String?>? altText,

  /// Raw bytes of the image.
  required final pulumi.Input<String> data,

  /// The IANA standard MIME type of the source data.
  /// Supported image types includes:
  /// * image/png
  /// * image/jpeg
  /// * image/webp
  required final pulumi.Input<String> mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'altText': ?altText,
      'data': data,
      'mimeType': mimeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      altText: pulumi.decodeOptionalInput(map['altText'], pulumi.decodeString),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
    );
  }
}
