// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_worker_autoscaling_metrics_cpu.dart';

class const GetAppSpecWorkerAutoscalingMetrics({
  /// Settings for scaling the component based on CPU utilization.
  final pulumi.Input<GetAppSpecWorkerAutoscalingMetricsCpu?>? cpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu':
          ?pulumi.Input.mapOptionalInputValue<
            GetAppSpecWorkerAutoscalingMetricsCpu,
            Map<String, dynamic>
          >(cpu, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalObjectInput(
        map['cpu'],
        GetAppSpecWorkerAutoscalingMetricsCpu.fromMap,
      ),
    );
  }
}
