// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rendered image contents for this page.
class const GoogleCloudDocumentaiV1DocumentPageImage({
  /// Raw byte content of the image.
  final pulumi.Input<String?>? content,

  /// Height of the image in pixels.
  final pulumi.Input<int?>? height,

  /// Encoding [media type (MIME type)](https://www.iana.org/assignments/media-types/media-types.xhtml) for the image.
  final pulumi.Input<String?>? mimeType,

  /// Width of the image in pixels.
  final pulumi.Input<int?>? width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'height': ?height,
      'mimeType': ?mimeType,
      'width': ?width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      height: pulumi.decodeOptionalInput(map['height'], pulumi.decodeInt),
      mimeType: pulumi.decodeOptionalInput(
        map['mimeType'],
        pulumi.decodeString,
      ),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeInt),
    );
  }
}
