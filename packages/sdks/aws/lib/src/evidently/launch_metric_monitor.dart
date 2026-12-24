// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_metric_monitor_metric_definition.dart';

class const LaunchMetricMonitor({
  /// A block that defines the metric. Detailed below.
  required final pulumi.Input<LaunchMetricMonitorMetricDefinition>
  metricDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricDefinition':
          pulumi.Input.mapInputValue<
            LaunchMetricMonitorMetricDefinition,
            Map<String, dynamic>
          >(metricDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricDefinition: pulumi.decodeObjectInput(
        map['metricDefinition'],
        LaunchMetricMonitorMetricDefinition.fromMap,
      ),
    );
  }
}
