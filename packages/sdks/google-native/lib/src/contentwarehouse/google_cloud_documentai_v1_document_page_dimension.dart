// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dimension for the page.
class const GoogleCloudDocumentaiV1DocumentPageDimension({
  /// Page height.
  final pulumi.Input<double?>? height,

  /// Dimension unit.
  final pulumi.Input<String?>? unit,

  /// Page width.
  final pulumi.Input<double?>? width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'height': ?height, 'unit': ?unit, 'width': ?width};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      height: pulumi.decodeOptionalInput(map['height'], pulumi.decodeNumber),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeNumber),
    );
  }
}
