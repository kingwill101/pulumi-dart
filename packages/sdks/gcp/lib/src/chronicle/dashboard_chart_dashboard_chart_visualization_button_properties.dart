// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationButtonProperties({
  /// Possible values are: `BUTTON_STYLE_UNSPECIFIED`, `BUTTON_STYLE_FILLED`, `BUTTON_STYLE_OUTLINED`, `BUTTON_STYLE_TRANSPARENT`.
  final pulumi.Input<String?>? buttonStyle,

  /// (Optional)
  final pulumi.Input<String?>? color,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'buttonStyle': ?buttonStyle, 'color': ?color};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttonStyle: pulumi.decodeOptionalInput(
        map['buttonStyle'],
        pulumi.decodeString,
      ),
      color: pulumi.decodeOptionalInput(map['color'], pulumi.decodeString),
    );
  }
}
