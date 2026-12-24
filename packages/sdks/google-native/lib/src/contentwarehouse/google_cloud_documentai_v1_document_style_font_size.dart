// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Font size with unit.
class const GoogleCloudDocumentaiV1DocumentStyleFontSize({
  /// Font size for the text.
  final pulumi.Input<double?>? size,

  /// Unit for the font size. Follows CSS naming (such as `in`, `px`, and `pt`).
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size, 'unit': ?unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
