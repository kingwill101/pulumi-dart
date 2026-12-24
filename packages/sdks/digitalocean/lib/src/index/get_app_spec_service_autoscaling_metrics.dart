// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_service_autoscaling_metrics_cpu.dart';

class const GetAppSpecServiceAutoscalingMetrics({
  /// Settings for scaling the component based on CPU utilization.
  final pulumi.Input<GetAppSpecServiceAutoscalingMetricsCpu?>? cpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecServiceAutoscalingMetricsCpu,
            Map<String, dynamic>
          >(cpu, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalObjectInput(
        map['cpu'],
        GetAppSpecServiceAutoscalingMetricsCpu.fromMap,
      ),
    );
  }
}
