// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Font size with unit.
class const GoogleCloudDocumentaiV1DocumentStyleFontSizeResponse({
  /// Font size for the text.
  required final pulumi.Input<double> size,

  /// Unit for the font size. Follows CSS naming (such as `in`, `px`, and `pt`).
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': size, 'unit': unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
