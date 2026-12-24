// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents two-dimensional positions.
class const EnterpriseCrmEventbusProtoCoordinate({
  final pulumi.Input<int?>? x,
  final pulumi.Input<int?>? y,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'x': ?x, 'y': ?y};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x: pulumi.decodeOptionalInput(map['x'], pulumi.decodeInt),
      y: pulumi.decodeOptionalInput(map['y'], pulumi.decodeInt),
    );
  }
}
