// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationSeriesAreaStyle({
  /// (Optional)
  final pulumi.Input<String?>? color,

  /// (Optional)
  final pulumi.Input<int?>? opacity,

  /// (Optional)
  final pulumi.Input<String?>? origin,

  /// (Optional)
  final pulumi.Input<int?>? shadowBlur,

  /// (Optional)
  final pulumi.Input<String?>? shadowColor,

  /// (Optional)
  final pulumi.Input<int?>? shadowOffsetX,

  /// (Optional)
  final pulumi.Input<int?>? shadowOffsetY,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'color': ?color,
      'opacity': ?opacity,
      'origin': ?origin,
      'shadowBlur': ?shadowBlur,
      'shadowColor': ?shadowColor,
      'shadowOffsetX': ?shadowOffsetX,
      'shadowOffsetY': ?shadowOffsetY,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
      opacity: pulumi.decodeOptionalInput(map['opacity'], pulumi.decodeInt),
      origin: pulumi.decodeOptionalInput(map['origin'], pulumi.decodeString),
      shadowBlur: pulumi.decodeOptionalInput(
        map['shadowBlur'],
        pulumi.decodeInt,
      ),
      shadowColor: pulumi.decodeOptionalInput(
        map['shadowColor'],
        pulumi.decodeString,
      ),
      shadowOffsetX: pulumi.decodeOptionalInput(
        map['shadowOffsetX'],
        pulumi.decodeInt,
      ),
      shadowOffsetY: pulumi.decodeOptionalInput(
        map['shadowOffsetY'],
        pulumi.decodeInt,
      ),
    );
  }
}
