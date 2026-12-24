// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_chart_dashboard_chart_visualization_markdown_properties.dart';

class const DashboardChartDashboardChartVisualizationMarkdown({
  /// (Required)
  required final pulumi.Input<String> content,

  /// A nested object resource.
  /// Structure is documented below.
  final pulumi.Input<
    DashboardChartDashboardChartVisualizationMarkdownProperties?
  >?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardChartDashboardChartVisualizationMarkdownProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DashboardChartDashboardChartVisualizationMarkdownProperties.fromMap,
      ),
    );
  }
}
