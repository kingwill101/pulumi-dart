// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how to handle de-identification of image pixels.
class const ImageConfigResponse({
  /// Determines how to redact text from image.
  required final pulumi.Input<String> textRedactionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'textRedactionMode': textRedactionMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      textRedactionMode: pulumi.decodeInput(
        map['textRedactionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
