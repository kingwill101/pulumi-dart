// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The dashboard's part position.
class const DashboardPartsPositionResponse({
  /// The dashboard's part column span.
  required final pulumi.Input<int> colSpan,

  /// The dashboard part's metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The dashboard's part row span.
  required final pulumi.Input<int> rowSpan,

  /// The dashboard's part x coordinate.
  required final pulumi.Input<int> x,

  /// The dashboard's part y coordinate.
  required final pulumi.Input<int> y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colSpan': colSpan,
      'metadata': ?metadata,
      'rowSpan': rowSpan,
      'x': x,
      'y': y,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colSpan: pulumi.decodeInput(map['colSpan'], pulumi.decodeInt),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      rowSpan: pulumi.decodeInput(map['rowSpan'], pulumi.decodeInt),
      x: pulumi.decodeInput(map['x'], pulumi.decodeInt),
      y: pulumi.decodeInput(map['y'], pulumi.decodeInt),
    );
  }
}
