// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dimension for the page.
class const GoogleCloudDocumentaiV1DocumentPageDimensionResponse({
  /// Page height.
  required final pulumi.Input<double> height,

  /// Dimension unit.
  required final pulumi.Input<String> unit,

  /// Page width.
  required final pulumi.Input<double> width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'height': height, 'unit': unit, 'width': width};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      height: pulumi.decodeInput(map['height'], pulumi.decodeNumber),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      width: pulumi.decodeInput(map['width'], pulumi.decodeNumber),
    );
  }
}
