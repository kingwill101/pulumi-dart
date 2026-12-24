// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Range of numerical values within min and max.
class const GoogleMonitoringV3Range({
  /// Range maximum.
  final pulumi.Input<double?>? max,

  /// Range minimum.
  final pulumi.Input<double?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': ?max, 'min': ?min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeNumber),
    );
  }
}
