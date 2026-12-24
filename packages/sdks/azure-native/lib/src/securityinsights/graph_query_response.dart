// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The graph query to show the volume of data arriving into the workspace over time.
class const GraphQueryResponse({
  /// Gets or sets the base query for the graph.
  /// The base query is wrapped by Sentinel UI infra with a KQL query, that measures the volume over time.
  required final pulumi.Input<String> baseQuery,

  /// Gets or sets the legend for the graph.
  required final pulumi.Input<String> legend,

  /// Gets or sets the metric name that the query is checking. For example: 'Total data receive'.
  required final pulumi.Input<String> metricName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseQuery': baseQuery,
      'legend': legend,
      'metricName': metricName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseQuery: pulumi.decodeInput(map['baseQuery'], pulumi.decodeString),
      legend: pulumi.decodeInput(map['legend'], pulumi.decodeString),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
    );
  }
}
