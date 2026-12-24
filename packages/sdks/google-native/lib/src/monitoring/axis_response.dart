// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A chart axis.
class const AxisResponse({
  /// The label of the axis.
  required final pulumi.Input<String> label,

  /// The axis scale. By default, a linear scale is used.
  required final pulumi.Input<String> scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': label, 'scale': scale};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      scale: pulumi.decodeInput(map['scale'], pulumi.decodeString),
    );
  }
}
