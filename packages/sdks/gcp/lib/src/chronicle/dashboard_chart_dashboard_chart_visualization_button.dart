// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_button_properties.dart';

class const DashboardChartDashboardChartVisualizationButton({
  /// (Optional)
  final pulumi.Input<String?>? description,

  /// (Required)
  required final pulumi.Input<String> hyperlink,

  /// (Required)
  required final pulumi.Input<String> label,

  /// (Optional)
  final pulumi.Input<bool?>? newTab,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationButtonProperties?
  >?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'hyperlink': hyperlink,
      'label': label,
      'newTab': ?newTab,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationButtonProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hyperlink: pulumi.decodeInput(map['hyperlink'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      newTab: pulumi.decodeOptionalInput(map['newTab'], pulumi.decodeBool),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DashboardChartDashboardChartVisualizationButtonProperties.fromMap,
      ),
    );
  }
}
