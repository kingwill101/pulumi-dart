// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationVisualMapPiece({
  /// (Optional)
  final pulumi.Input<String?>? color,

  /// (Optional)
  final pulumi.Input<String?>? label,

  /// (Optional)
  final pulumi.Input<int?>? max,

  /// (Optional)
  final pulumi.Input<int?>? min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'color': ?color,
      'label': ?label,
      'max': ?max,
      'min': ?min,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      max: pulumi.decodeOptionalInput(map['max'], pulumi.decodeInt),
      min: pulumi.decodeOptionalInput(map['min'], pulumi.decodeInt),
    );
  }
}
