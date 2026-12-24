// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartVisualizationTooltip({
  /// (Optional)
  final pulumi.Input<bool?>? show,

  /// Possible values are: `TOOLTIP_TRIGGER_UNSPECIFIED`, `TOOLTIP_TRIGGER_NONE`, `TOOLTIP_TRIGGER_ITEM`, `TOOLTIP_TRIGGER_AXIS`.
  final pulumi.Input<String?>? tooltipTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'show': ?show, 'tooltipTrigger': ?tooltipTrigger};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      show: pulumi.decodeOptionalInput(map['show'], pulumi.decodeBool),
      tooltipTrigger: pulumi.decodeOptionalInput(
        map['tooltipTrigger'],
        pulumi.decodeString,
      ),
    );
  }
}
