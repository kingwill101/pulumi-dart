// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a list of Media types (f.k.a MIME Types) and associated file extensions subject to filtering.
class const MimeTypeFilterResponse({
  /// A list of file extensions associated with the specified Media type (e.g., .json, .png). To specify files with no extension, use an empty string ""."
  final pulumi.Input<List<String>?>? extensions,

  /// The Media Types (f.k.a MIME types), following IANA standards (e.g., application/json, image/png). For a more detailed list of allowed media types please refer to the Tika documentation: https://github.com/apache/tika/blob/main/tika-core/src/main/resources/org/apache/tika/mime/tika-mimetypes.xml
  final pulumi.Input<String?>? media,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'extensions': ?extensions, 'media': ?media};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensions: pulumi.decodeOptionalInput(
        map['extensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      media: pulumi.decodeOptionalInput(map['media'], pulumi.decodeString),
    );
  }
}
